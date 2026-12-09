搜索栏初始化：输入框已有值时显示 cancel target、隐藏 filter target；connect 后移除自身 controller（避免 morph 重复绑定），cancel() 会去掉查询参数重新访问当前路径。

```erb
<div data-controller="search" class="field is-grouped">
  <input data-search-target="input" class="input" value="关键字">
  <button data-search-target="cancel" class="display-none">取消</button>
  <div data-search-target="filter">筛选</div>
</div>
```

源码 connect 里 cancelTarget.addEventListener("click", this.cancel) 传的是未绑定 this 的方法引用，点击取消时 this 指向按钮而不是 controller；接入业务页面时需留意。
