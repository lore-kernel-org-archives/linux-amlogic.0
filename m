Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1A9606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wqsY21DY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nq2dcmCy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yGmxK/iGGYlBT0hmfSXgN41+m3iFCSmuWR2KpWvCWBg=; b=wqsY21DYChFYuioJ4khFmq0YDr
	INgZ+JvxuOv5vVrUyJfbAHDCbqpjHBG4FUqZaSLBajwcgFjGztGS2eP3YgpW5TlcKYhVPgTiwTsGD
	waM9lgh3TWCptVFTLIQEnt2ObfcSx9bnuoICx8oEDpeGVVu6TEYbwBBMBgZQsTAJVxAlnkJxvTThi
	hZFnoVF++kqNJTV53wSJPyBLehv2ldFZ0DZ2F4DunURVTXTBfiw1Z1H7DTqsH5xyvv+IlIEn9HelY
	ZR+aPqIjFHW17iJHzBVH1Ss2K4Fdnc/IKOg01F9KuUXrNxyQclj7JM3zazOshuM6TBDWDRwI7xY3X
	9tXDDhoA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8pF-0000000F9pq-0uKp;
	Thu, 03 Dec 2026 15:34:25 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8pD-0000000F9p3-2Anm
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:34:24 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so86470765e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312062; x=1796916862; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=nq2dcmCyygHDFk5Ou+I8/0Z03xB8354AwKV/DBJkh3GkNz38RhY9V1fYF4R7D+YhC+
         Oxd/2l1CbaSU257J/rqdAQylxDy0CNBrvbfuvQVggBbOUWzKpZzR6+15M31tWtF68K9I
         PQ7Rlnu269SMFf69ik784wjNaUBB0+rIqUwqhpLg5Pta719b8Yqh8R4f/P10uNLcrPAg
         +tDVWNOvOQahNNSy1HDC8PsNklOIa6jJqOjODe57aloSw5bG0tLap2S54LByYWa/POnR
         FVpkUTlq1qi9ohkQxw9t0zY38PfTt4gP4addetqRd1kqFoz/EBjLktdP3PqrchYDw98m
         qtgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312062; x=1796916862;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Spf1p470WXTrhF+cnWi8UW9HrKNdiXEelvT4xSUmCwA=;
        b=bYthAOnL/wnRxTWuQVHWdcDHtHAQlb+WrlNgURUAvzoVC9d1eQiZHpRl6xu1701grj
         Er/fMuZSKAFxNimuM02xy2qXCF9kvyqLHpezVt+5/gbz/qOy42OV4aKvjlBsJ1lihYx1
         6PhDYGYbc2+VKJwstleLQMtRZQ1qK0XuDRnFQLFQ2mnfYKX1z5tIu0bWeFWoudxs1V9R
         G8yF1ptNf+qtGr8x5xvPGYJnJiJVGz2s23Z2BnZJanHRtISFTSzXP/SuKb1j/ElESkg5
         2rxrVOdjGRda2/g9OHU+sWs5Tj0ckEn61AXZaKed/4nAu5vR6JMDtgdBHznSmM+WpDBv
         nUGQ==
X-Forwarded-Encrypted: i=1; AL+hErFTgcCdLxcWzu/j15HF6vZSp86HQJEZSr1cGm/8CmMQEJto02XjAMDWtseXpjQaUs4lFNtSGj48rd46f/9C@lists.infradead.org
X-Gm-Message-State: APuU4Z84ROhTOeFNVKNj2iioUuaeEIiVdUixTkYCrbzd1evftE1xOqsA
	RrTv9bI215l8hy9CW0ZccizcK4ws7xh3l1MQa7yfMC3XcRCyqmu4+zgHf3piT4oEdEYIIdioX3o
	nV8C2
X-Gm-Gg: AZFdTZelb7LTUWoVSoJ49gR/VqObxyk3D2h1Jtsqw0PPIYCUaN7EdUJXSUM0Jb6f+HT
	WNc1W4ABTIyiBkzYOUJWv6NgOUSbS56gdsjwtOpE57YkMRQ52vDDWusv8HE1dKsrgIUGyJ3j5lR
	ToulhHUAeMln6mIGgvBqkIGsqNsapWq1xIvIXT7PYi7ZAjRAs41QbeYOWzQ6PThmoPlyWrf1b5E
	sJhRNlhp7ErTxLny/hDQ2OQSHze0B3/NqlVI+sKWukcLMSzJihSa1Rg+Lxyj745WbGh8wSCDjiV
	TXEtTMWtWDCjyXOR3vrURaKI4EUf/fHm3NkIFtV6AFhU8TFdCfn247U2oxVMp9O4REI1Q05mbP/
	v4Vc6Qy2jCMTrMIhf19TicrWlM23g7K7B6PoPWvUUOweH0qekkCds4ZdL3Sszb0IFs9GJMBl1sG
	HThGjGnmF8rO4FICWsbaEhGUK4iZQgoKDVxeHFvmKEFD/RS84UWEVdtMCEPa6wkyfKu/JNbyxGR
	sHW++3IixG4Dyf23usx8qZR3h/KGpp8GgAHxAHL7SntsLATvBUAnfQN+hMVmB2typ1j2zXyxKZ1
	QNqLowLTjoJff5BLGpVRAne9rqQsHIspEkUrWggNmwq4fKdU
X-Received: by 2002:a05:600c:6298:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bb88934652mr857013255e9.27.1796312061848;
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bba3d3679bsm315742045e9.2.2026.12.03.07.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:34:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 01/13] clk: divider: Add
 CLK_DIVIDER_INVALID_ZERO flag
From: Jerome Brunet <jbrunet@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: Jian Hu <jian.hu@amlogic.com>, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <sashiko-outbox-242919@kernel.org>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-1-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242919@kernel.org>
Date: Thu, 03 Dec 2026 16:34:19 +0100
Message-Id: <179631205956.3767986.11907283935334249760.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1965; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=7y/yRgq+YKjUyrMRHfuRT81wLu3jMWYNlVyMDV3ihzc=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3b+/ykRcfyi3cMUzjyxZm+Co269P3uVWucAYtvvNr
 giJ+WekOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjCRQHaGf1pbn0cL3XeN271h
 7WlPk9ebZjT93KT7h1P4+IZrQjP8tj5iZJhnbnFIpOLtjakMbvv8Tqb03Z7js1kmd6W5MX/VUrd
 nPVwA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073423_595139_3C98FB67 
X-CRM114-Status: GOOD (  15.30  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-01 09:10:14+00:00, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] clk: divider: divider_ro_determine_rate() ignores
>   CLK_DIVIDER_ALLOW_ZERO
> --
> 
> commit 4e759b85217f16d179883cd2a607d512a8a7c0a5
> Author: Jian Hu <jian.hu@amlogic.com>
> 
> clk: divider: Add CLK_DIVIDER_INVALID_ZERO flag
> 
> This commit adds the CLK_DIVIDER_INVALID_ZERO flag so divider_recalc_rate()
> returns 0 instead of parent_rate when the decoded divisor is zero, and
> makes divider_ro_determine_rate() return -EINVAL on a zero divisor.
> 
> > diff --git a/drivers/clk/clk-divider.c b/drivers/clk/clk-divider.c
> > index f68216c65d3df..74ae203e5ff8a 100644
> > --- a/drivers/clk/clk-divider.c
> > +++ b/drivers/clk/clk-divider.c
> > @@ -143,6 +143,9 @@ unsigned long divider_recalc_rate(struct clk_hw *hw, unsigned long parent_rate,
> >  
> >  	div = _get_div(table, val, flags, width);
> >  	if (!div) {
> > +		if (flags & CLK_DIVIDER_INVALID_ZERO)
> > +			return 0;
> > +
> >  		WARN(!(flags & CLK_DIVIDER_ALLOW_ZERO),
> >  			"%s: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set\n",
> >  			clk_hw_get_name(hw));
> > @@ -380,6 +383,8 @@ int divider_ro_determine_rate(struct clk_hw *hw, struct clk_rate_request *req,
> >  	int div;
> >  
> >  	div = _get_div(table, val, flags, width);
> > +	if (!div)
> > +		return -EINVAL;
> 
> [Severity: Medium]
> Does returning -EINVAL here unconditionally break read-only dividers where
> a zero divisor is a valid divide-by-one bypass (such as those using
> CLK_DIVIDER_ONE_BASED | CLK_DIVIDER_ALLOW_ZERO, like DEFINE_SG2044_DIV_RO
> in drivers/clk/sophgo/clk-sg2044.c)?

Looks like a pre-existing issue (that needs fixing).

It would have either ask the parent to round to zero is CLK_SET_PARENT_RATE is set
or divided by zero. Probably need to check for ALLOW_ZERO is _get_div()

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
