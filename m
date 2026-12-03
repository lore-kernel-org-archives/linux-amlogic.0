Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C57606A336
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JCPOtKLd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=pbVz9lRF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BTUreknamPVTReffBZItqmu7PNU8VCKF36HZMM8d2Xg=; b=JCPOtKLd15odm1C0Cffhshc6/P
	pT4bJOhTs79uentprnkUht9vJaIlb2xTcCfOiEAMVrlAR4wpEua1ltcwcuw3o3VAbRmIrVdTOFRba
	8XFoM3gf14XFQZJy3oorAWbvRMrN2CQTmWrup6z6pvSHmMBf3yfXIieoFnLry43/GMnRFaUFMrUan
	eJLa6R07uDRUN9ua6SheLNn9xw4yyMQGKDN04bnyR9p88V+xzgHYv22WxB7s01rI/icuqRDQMvDQJ
	wozEaXzwpFNeAViGKrqyrdGzjt3NG8pktiNxU7/mCehDO8lugkqNHp4FT/iG7I6wngwIPJYVUZgWt
	JtmpA7IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Rq-0000000F4hK-3E9L;
	Thu, 03 Dec 2026 15:10:14 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8Ro-0000000F4f1-1dz3
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:10:14 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c4395d31228so2543550566b.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796310610; x=1796915410; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=pbVz9lRFKcxc9VBsuifEBzjZ6qTmOiVrH0ctfb/ZbAHcMk9mUx/kY1ZUR913OPsMA5
         IgkoIJ8XEjKjY5fm+vpTa4dQBtiWsDn/kABfBdQYzygyoACWeMPe3GitLUnmYVTsFFpa
         06fQj6MxEDenCPzWGYbQQdXhojdrS2mKvXK6h74Zd5X2R9vGKSFJMN5Qfj7z773Rw3vn
         yB3QiZz3oZ0oI/d4ZSm3l6pUnuOs5jbHUxlj7TSKHWaZ5CWTuojU8aNV4ASWQhp1EEm7
         WlO5rMheFlqwKRSGgE+10welQvLLtwXldMYECoGRXmHQcJpBW8SFNWuXBSkp4X+1HAyV
         cIVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796310610; x=1796915410;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mW/60/CKZ2tKHEzY5VyqULOa3+5kBvzJ59XwJo+ZaV4=;
        b=fizeHIl2OUsCFmyD1Z8mUDkYZMJT8EAFN9aHXsPnrRbY2+DZUlaAkoVqEt9/HQlZpY
         0HOUKZDIBZydLlKD2nR0FH/CgwOtWQBZzYNOY7QaW3M3HffKSVjwmlSTHEA0yk6b1Pcw
         FhS+IkhUB6iiehtHaSJ7JHM8KDlxna6YGV8692MpfeC1yFw+52CRXvn2XugEidqQvGtx
         YrklMkh3aDsR3M5Y+N0AvtBCv0vfTEgl1f6P87W9t0j6WQvGkSgQYKpgvzX3OIMx6mA6
         +2FxPQu4PvpQh1fUHD8YBuJ5eYn69gA6hdfu6MzSjMutvSfKwDqjMql90LYi0A7Wt2RS
         pHVQ==
X-Forwarded-Encrypted: i=1; AL+hErELhYd/u23URye49nzbf4E/XU36ysQyFEi+thw2utaiFWx6+bmEkyEKVVqLSkOPFRdC08ogEDaboOdHdG9l@lists.infradead.org
X-Gm-Message-State: APuU4Z8um64easNEkTiyfBGZVSSVt0IRQHmQCTkLlPu6SWm2pRgY3aI6
	ez8+6Z18M7Mami4k0vjaWD13o2TvUQmuYfuHbWABwARxtBS0wwTTLxZmrbO7eq9HPut5j1XS64s
	Ls/wo
X-Gm-Gg: AZFdTZdxS+LK9ex0HwgvgTLrINDCrMwo8iDFgpeJOmWpCxxBH0M95EPbEKdVEKyKNu1
	R4vXSp+fpHi3wdrTKnizGFubXlQj5q+mxdlV/sT4g3p7epbUd9Uyn7Fn6DX7lZkB2VeMWFSFG4t
	vyCOvGZcIlVoPYJ1DOcQAeikTAWgC4cMXXID2hMSOoff6lJWuzmMCjtH50aAjei5yyd1yXNOEMh
	5Phztx8pWZ/6atdsJQwEM0yzcoOxyWgHDNPRuKjduZ/gs9Abr0D5/SLiILLeeS4EXMTD7k1rvFv
	j7lU31LiudPuf6p8k46zgHU5r1hah/CQ2oOkp6GWGIsOzN/GeTPFuutNTaVbfDYs3dcTG4KNPl7
	9vXV2W9icSaHnlUU5IMs6tCSMTxNu+ke/ATNfsc2DNcL+8Y9xyeLdXh8FnvXUm5SXbazXX2WSXd
	lro9n0TpgLk/dT8Q+xbRKdX4xQgSVk+FIkTGqldZVLJegHiDceoYsofa70r4B9zG7uNpoUysLyP
	ViF4aSB5XdguxUIStCCw1ihkC7rqOPk6kw/rXIeUE0EuAXe3MHATl59m8Cau9OuuJjoMe1w5bG2
	f3ueLKJNbaVwq02vRaMQmeBl3TXQX3WAAlZBNg2KKfoyqJuRcsb/2hygJ34uphwTPeHszg==
X-Received: by 2002:a17:906:115a:b0:c3e:ee86:d2c with SMTP id a640c23a62f3a-c513a866684mr3062993466b.27.1796310610250;
        Thu, 03 Dec 2026 07:10:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm839554466b.14.2026.12.03.07.10.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:10:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
 <sashiko-outbox-242942@kernel.org>
 <77c5295f-f5f9-4b43-b4ab-265300d0897a@amlogic.com>
Date: Thu, 03 Dec 2026 16:10:08 +0100
Message-Id: <179631060852.3767986.14591587256472203348.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1631; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=axFR7zdkciRRa1Ocm0N02zwQSIR694+00B+fL7uNq3Q=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCbQFVf/4dCJHj/vRzx7crMXneUsyP0oPX6AhkVyy+c
 /J+UvG1jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwkK5CR4VnrX/3uuPSZwa7/
 N7gbeV6yLIx+UZ07qUlVKPb1Vc11HQz/gzbdN9v7802Ntk6nMEcXg+qkh49zViZFJW7jz7tXwr6
 LGQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_071012_476605_15FCAA68 
X-CRM114-Status: GOOD (  16.05  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-02 17:19:31+08:00, Jian Hu wrote:
> On 12/1/2026 5:16 PM, sashiko-bot@kernel.org wrote:
> 
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issues to consider:
> > - [High] clk: meson: gxbb: accidental revert of gxbb_cts_encp_sel mux
> >    shift to 20
> > - [Medium] clk: meson: gxbb: missing zero-divisor flag on gxbb and gxl
> >    hdmi_prediv
> > --
> >
> > commit 3ea24038e4185d59261a086515637e35e0fcb1ea
> > Author: Jian Hu <jian.hu@amlogic.com>
> >
> > clk: meson: gxbb: Model the PLL pre-divider as a divider clock
> >
> > This commit models the GXBB and GXL PLL pre-dividers as separate divider
> > clocks parenting the DCOs and replaces the GP0 PLL parameter tables with
> > multiplier ranges.
> >
> > [ ... ]
> > [ ... ]
> > [Severity: Medium]
> > Should gxbb_hdmi_prediv and gxl_hdmi_prediv also set
> > CLK_DIVIDER_INVALID_ZERO?
> >
> > Previously, meson_clk_pll_recalc_rate() returned 0 when the pre-divider n
> > field read 0.  With only CLK_DIVIDER_ONE_BASED, if HHI_HDMI_PLL_CNTL[13:9]
> > is 0 at boot before the display driver initializes the HDMI PLL,
> > divider_recalc_rate() triggers a WARN() during clock registration and
> > returns the parent rate instead of 0 Hz.
> 
> Unlike G12A, the HDMI PLL on GXL and GXBB is pre-initialized by firmware.
> The divider register reads back as 1 rather than 0 at clock registration 
> time,
> so we do not need `CLK_DIVIDER_INVALID_ZERO` and no WARN will be triggered.
> 
> 
> I will add comment for hdmi_prediv in v3.

I think it is safer to follow sashiko advice on this

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
