Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7924606A688
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SONmlgRi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=QeOlvc/E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KhS6qTeTbrJ245uTj8mkENsPyhZF0ERpUJeEePyQjhs=; b=SONmlgRigp5y26O79sGsbhAYJh
	i6uHwpgCXV9i0hH7I84FpLrC4YJz7nL39s7IIPI/H3sNA+OkweRPDcsOIuJbNk9vuPpityR7NoJxb
	XS787TPGFQtTY3XBo+I5MGdqoJNyzujoFksCSoApDTV6Kk0wttKWdpL2IQi4iViUCgUhCGX42PZHU
	tGS8vrQJqiaIIEGhnBQhbCVA5quzdZ5fiI0nSeVJLsNCA8l6eI1HLGyI+SsrFtB8lPucP4PH2EXOF
	dOPX/E53chgcG+hkY8U4/uLFm24hdgxxwSzTCMke7ro+lYcqweqCVv4daJWySVaTeT5LPH4LRkU9t
	geUyqbpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mS-0000000F8xz-1Yka;
	Thu, 03 Dec 2026 15:31:32 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mG-0000000F8eg-2nWV
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:23 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso25532245e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311879; x=1796916679; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pAZjrA7vaDdz4nx9smaFEHsoU1cheUAeYFstoC9Ea3g=;
        b=QeOlvc/EDvH98YHF5pwlDYY8b+XSHTVhFx4X/Dc0XZXZuF8/XJ4J5wkyh9F/nwMHHG
         WBP8OhvZ/PzqWjL0pny81L/CMr6QS2QWe55QxnUj6YdZXsMC+PEed6kjgoAuaTNbewOJ
         JaHwkX/jJ6kyrcJ4Bio63AWswc5LCYEjhuGm48mydZnq12XZr7U/219P8asYWq5ZPvKQ
         oVcLdAsYP1AtI9seDT0dB7R1fk1pJ/x20XTDVNH8XZ5UWfiREdA2UCpeTbaq5idE30TM
         pjKTWwHiWlunLwIQo2Wdh9TxUCocK98dI4xnoU61gmpVMMAJ6zL7a0ZbJl+dBInXLZlU
         743Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311879; x=1796916679;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pAZjrA7vaDdz4nx9smaFEHsoU1cheUAeYFstoC9Ea3g=;
        b=SwSk98edqSFWBwspRIsszEsC/iGyBdkKsW8hYhoU++a01I/PijVVaMWp8SBZgb9i/9
         Da3C+Qfn2sKc50V7taO/hYuxIKUwEJSGyvJRKq6Pugyh99HnTUJux90+hqnf+7eIoBWh
         E68B4OT8EK7Ur1YPYMhtfpqdasyE3fAUV7IuNX82pLYjGPSc5kUgUUjvpQ2U2Ca7hMxE
         glp44uawVBj8PEglgIxV/B3aGexr3o58ZtpNgG6lIehccDbL2unGGXewEjmhB/yyRweX
         NNuA/NRzr9RSGrjcP7IUSebRAOFUbqkGS2gqEMGLMqNRps3wrrImza3i5oTp5REAFFpd
         MGBA==
X-Forwarded-Encrypted: i=1; AL+hErE6EWu7G2bsJSHv2fPHyL8uTjc2c+dN1oWAz72XnoH/RUnDePJaMSyQ8GY2SrgF9xn1gqd7MeGZ6ZqbMYOV@lists.infradead.org
X-Gm-Message-State: APuU4Z8jKKvMDGvNL7Hyo5NrWi1gZusyFaExIJp2WhkO8alURhkV8GCK
	vM5yCftgdHLVyGUEWilYsUIeur9QL6LsjzB81UxawfLekVvvBpmEESGq/j7ve1cPwMg=
X-Gm-Gg: AZFdTZcFNCo2YLIayYYOCaWw3GdUblE/XEE0zaZ9bQikqDeV/o4Rr8Re9S2TKRyzX62
	O746e5csQ+jJc5GOURsyMOklBcFFJGux6KTTP50R6lWMwLDnJRbwSUnDGwMM1/pVZIXuiRgqQAc
	YksfaEtnnsy0fuZx4V+gq0+DfypEqvLB9W8XaKoj+H5Q0ldPanNq44JeG9uBE+crtRQPWbFSLpL
	2J8OtUdvC9es59zG67XUTKp13daQE7+qyo0mewilmrTqR9jedqCBYuCdsnDtq0i+P7XyBH1gwSm
	VrEcvCS79Rl4vQ1NrXoJthmrx5esRKMYcgv90YSxQhPih25lL9ek9SylrVwS7L+KZi0FdwGzpR2
	eraV2ClqRLoyzRnpu1PCia8FPw18dvdsq3WKViNRz9SPpceAk7LBZx3Qmf8iK6WHWWYVIaLQvyl
	GxQFtfldCuhXojCnAoC5VxQgGDZYR7ELSpuIVBmLTgF0rHYYltbFAk6+K1rOefjEfIjg0kbcdlM
	UYXiahxKj+injy1CohL/2PPwYrKdn6mcTkxRvd3AugfJqeu7BRpmSsE6mq9yPvcvQB2GGcJ9DsC
	NotK6TIAiflgzQ2Ikc6kHtJJQY+1cs+zSyYkdel1d9JtWyGH
X-Received: by 2002:a05:600c:a085:b0:4bb:7bee:5496 with SMTP id 5b1f17b1804b1-4bb8880f04dmr907379125e9.13.1796311878747;
        Thu, 03 Dec 2026 07:31:18 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe005fa80sm80284245e9.8.2026.12.03.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 13/13] clk: meson: pll: Remove the dedicated
 n parameter
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-13-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.17231959955084064873.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8234; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=PWjFAtlKst5yjIqPkm7vxP/ShrQqNEFXa9TR42dUS1E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3Va73v1mbzmzfP/12XPPrzAuqNfddL9xvzpnt9bdn
 q/3l/3v6yhlYRDjYpAVU2Sp4a4Wfyep9WXWdJ3bMHNYmUCGMHBxCsBEzq5lZNjC1lbId+ZDeHtt
 el33U/30Mqs/iyJuKTemmd0Nje5ZOoGRYaM92zX/HZs26H3e41yaz9V9onK+/ddVpY8YD8hJlrb
 84gAA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073120_787266_F728CFEB 
X-CRM114-Status: GOOD (  35.17  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The Meson PLL framework models the PLL pre-divider (N) using a dedicated
> field in struct meson_clk_pll_data. Since the common clock framework
> already provides a generic divider implementation, there is no need to
> keep PLL-specific support for it.
> 
> Remove the dedicated n parameter from the framework and simplify the PLL
> rate calculation accordingly.
> 
> The parent rate is now negotiated on every rate request: the middle of the
> multiplier range is tried first, then the boundary the computed multiplier
> overflowed, and the request is rejected if the multiplier still does not fit.
> 
> The PLL tables are arrays of struct pll_params_table entries, which only
> carry a multiplier now that the pre-divider is gone. Replace them with
> 0-terminated arrays of unsigned int.
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/axg.c     |  10 +-
>  drivers/clk/meson/clk-pll.c | 241 +++++++++++++++++++++++++-------------------
>  drivers/clk/meson/clk-pll.h |  14 +--
>  drivers/clk/meson/g12a.c    |   7 +-
>  drivers/clk/meson/meson8b.c |  58 ++---------
>  5 files changed, 150 insertions(+), 180 deletions(-)
>
> diff --git a/drivers/clk/meson/axg.c b/drivers/clk/meson/axg.c
> index 8c5a2640324c..55c0f4ffb075 100644
> --- a/drivers/clk/meson/axg.c
> +++ b/drivers/clk/meson/axg.c
> @@ -838,13 +838,7 @@ static struct clk_regmap axg_pcie_prediv = {
>  	},
>  };
>  
> -static const struct pll_params_table axg_pcie_pll_params_table[] = {
> -	{
> -		.m = 200,
> -		.n = 3,
> -	},
> -	{ /* sentinel */ },
> -};
> +static const unsigned int axg_pcie_pll_mult_table[] = { 200, 0 };
>  
>  static const struct reg_sequence axg_pcie_pll_init_regs[] = {
>  	{ .reg = HHI_PCIE_PLL_CNTL1,	.def = 0x0084a2aa },
> @@ -883,7 +877,7 @@ static struct clk_regmap axg_pcie_pll_dco = {
>  			.shift   = 29,
>  			.width   = 1,
>  		},
> -		.table = axg_pcie_pll_params_table,
> +		.table = axg_pcie_pll_mult_table,
>  		.init_regs = axg_pcie_pll_init_regs,
>  		.init_count = ARRAY_SIZE(axg_pcie_pll_init_regs),
>  	},
> diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
> index 29b5222983df..cbe1da6fe636 100644
> --- a/drivers/clk/meson/clk-pll.c
> +++ b/drivers/clk/meson/clk-pll.c
> @@ -14,7 +14,7 @@
>   *        +--------------------------------+
>   *        |                                |
>   *        |             +--+               |
> - *  in >>-----[ /N ]--->|  |      +-----+  |
> + *  in >>-------------->|  |      +-----+  |
>   *        |             |  |------| DCO |---->> out
>   *        |  +--------->|  |      +--v--+  |
>   *        |  |          +--+         |     |
> @@ -23,7 +23,7 @@
>   *        |                                |
>   *        +--------------------------------+
>   *
> - * out = in * (m + frac / frac_max) / n
> + * out = in * (m + frac / frac_max)
>   */
>  
>  #include <linux/clk-provider.h>
> @@ -31,6 +31,7 @@
>  #include <linux/err.h>
>  #include <linux/io.h>
>  #include <linux/math64.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  
>  #include "clk-regmap.h"
> @@ -52,8 +53,7 @@ static int __pll_round_closest_mult(struct meson_clk_pll_data *pll)
>  }
>  
>  static unsigned long __pll_params_to_rate(unsigned long parent_rate,
> -					  unsigned int m, unsigned int n,
> -					  unsigned int frac,
> +					  unsigned int m, unsigned int frac,
>  					  struct meson_clk_pll_data *pll)
>  {
>  	u64 rate = (u64)parent_rate * m;
> @@ -66,7 +66,7 @@ static unsigned long __pll_params_to_rate(unsigned long parent_rate,
>  		rate += DIV_ROUND_UP_ULL(frac_rate, frac_max);
>  	}
>  
> -	return DIV_ROUND_UP_ULL(rate, n);
> +	return rate;
>  }
>  
>  static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
> @@ -74,19 +74,7 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
>  {
>  	struct clk_regmap *clk = to_clk_regmap(hw);
>  	struct meson_clk_pll_data *pll = meson_clk_pll_data(clk);
> -	unsigned int m, n, frac;
> -
> -	n = MESON_PARM_APPLICABLE(&pll->n) ?
> -		meson_parm_read(clk->map, &pll->n) :
> -		1;
> -
> -	/*
> -	 * On some HW, N is set to zero on init. This value is invalid as
> -	 * it would result in a division by zero. The rate can't be
> -	 * calculated in this case
> -	 */
> -	if (n == 0)
> -		return 0;
> +	unsigned int m, frac;
>  
>  	m = meson_parm_read(clk->map, &pll->m);
>  
> @@ -94,21 +82,20 @@ static unsigned long meson_clk_pll_recalc_rate(struct clk_hw *hw,
>  		meson_parm_read(clk->map, &pll->frac) :
>  		0;
>  
> -	return __pll_params_to_rate(parent_rate, m, n, frac, pll);
> +	return __pll_params_to_rate(parent_rate, m, frac, pll);
>  }
>  
>  static unsigned int __pll_params_with_frac(unsigned long rate,
>  					   unsigned long parent_rate,
>  					   unsigned int m,
> -					   unsigned int n,
>  					   struct meson_clk_pll_data *pll)
>  {
>  	unsigned int frac_max = pll->frac_max ? pll->frac_max :
>  						(1 << pll->frac.width);
> -	u64 val = (u64)rate * n;
> +	u64 val = (u64)rate;
>  
>  	/* Bail out if we are already over the requested rate */
> -	if (rate < parent_rate * m / n)
> +	if (rate < parent_rate * m)
>  		return 0;
>  
>  	if (pll->flags & CLK_MESON_PLL_ROUND_CLOSEST)
> @@ -139,58 +126,77 @@ static bool meson_clk_pll_is_better(unsigned long rate,
>  	return false;
>  }
>  
> -static int meson_clk_get_pll_table_index(unsigned int index,
> -					 unsigned int *m,
> -					 unsigned int *n,
> -					 struct meson_clk_pll_data *pll)
> +static unsigned int meson_clk_pll_min_mult(struct meson_clk_pll_data *pll)
>  {
> -	if (!pll->table[index].n)
> -		return -EINVAL;
> +	unsigned int i, min_mult = UINT_MAX;
>  
> -	*m = pll->table[index].m;
> -	*n = pll->table[index].n;
> +	if (pll->range)
> +		return pll->range->min;
>  
> -	return 0;
> +	for (i = 0; pll->table && pll->table[i]; i++)
> +		min_mult = min(min_mult, pll->table[i]);
> +
> +	return min_mult == UINT_MAX ? 0 : min_mult;
>  }
>  
> -static unsigned int meson_clk_get_pll_range_m(unsigned long rate,
> -					      unsigned long parent_rate,
> -					      unsigned int n,
> -					      struct meson_clk_pll_data *pll)
> +static unsigned int meson_clk_pll_max_mult(struct meson_clk_pll_data *pll)
>  {
> -	u64 val = (u64)rate * n;
> +	unsigned int i, max_mult = 0;
> +
> +	if (pll->range)
> +		return pll->range->max;
> +
> +	for (i = 0; pll->table && pll->table[i]; i++)
> +		max_mult = max(max_mult, pll->table[i]);
> +
> +	return max_mult;
> +}
>  
> +static unsigned int meson_clk_pll_rate_to_mult(unsigned long rate,
> +					       unsigned long parent_rate,
> +					       struct meson_clk_pll_data *pll)
> +{
>  	if (__pll_round_closest_mult(pll))
> -		return DIV_ROUND_CLOSEST_ULL(val, parent_rate);
> +		return DIV_ROUND_CLOSEST_ULL(rate, parent_rate);
>  
> -	return div_u64(val,  parent_rate);
> +	return div_u64(rate, parent_rate);
>  }
>  
> -static int meson_clk_get_pll_range_index(unsigned long rate,
> -					 unsigned long parent_rate,
> -					 unsigned int index,
> +/* m_hint must be non-zero */
> +static int meson_clk_get_pll_parent_rate(struct clk_rate_request *req,
> +					 unsigned int m_hint,
> +					 unsigned long *parent_rate,
>  					 unsigned int *m,
> -					 unsigned int *n,
>  					 struct meson_clk_pll_data *pll)
>  {
> -	*n = index + 1;
> +	unsigned long pr;
>  
> -	/* Check the predivider range */
> -	if (*n >= (MESON_PARM_APPLICABLE(&pll->n) ? 1 << pll->n.width : 2))
> +	pr = clk_hw_round_rate(req->best_parent_hw,
> +			       DIV_ROUND_UP_ULL(req->rate, m_hint));
> +	if (!pr)
>  		return -EINVAL;
>  
> -	if (*n == 1) {
> -		/* Get the boundaries out the way */
> -		if (rate <= pll->range->min * parent_rate) {
> -			*m = pll->range->min;
> -			return -ENODATA;

The correct error would be EINVAL and what you are doing is incorrect

CCF determine rate is a best effort operation so you don't error out
on this. Simply compute the multiplication resquested and round it
to the best the PLL can acheive according the tables, values, frac
and boundary.

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
