Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0405B606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 13:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=018Ja005;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=AO8Ac5Zu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Rm5q1GsAnFDHPdh3HcnhqExfrp+mnlJhI91NPLILoZg=; b=018Ja005Y9aEf5wgyHQNtqR05w
	LnZXYgbV9inJppfpRnmj0MECFrLd8eVu00KH7v8VWpyacTMbSYKg1Ow+z4h6UwYxOx74YIPW1Apwu
	w15XNWMF3oF8RvsEPp0zA85jFf6M+K7YaaIaAgOmYtlpo2ndxfkiTRqDZQyISqyMGeK+R6+VlHP6g
	ewQuKwQbNyt4Eg+v5zo+0Ms/a1fmCUoX0Q6b2o/WSYa+TteaAV1AatTLiWmkVf9HhrZoM2C7btddZ
	UL51YmHcWBXVXUOaXdv5EocMioXV/zXh5w5nt+FkL8eUGrFKsg/jvPbqzmJ5KeMVKIzMNYymkqOem
	pP7oipkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXXl-0000000420E-1ipB;
	Tue, 29 Dec 2026 13:47:13 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiXXi-000000041zr-1pDZ
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 13:47:12 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bf34cbec06so13177375e9.1
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 05:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798552028; x=1799156828; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=AO8Ac5ZuKSTGODClq1k/J/wW3mkpttML8vpb1ne+gj+si4PyqOHC0tt37RCTHnB66q
         wrJKriNQRpOi6d9zmjyacquE9QoKm4DPkUgsF+lyrmCLrPH74Mr/5WwH+jNev2Qndvts
         Ka/H6H32t4bZgxpvOZzBeCkSQ+iNtT0sINAChiS4IzR6A9PQFB0lccDyL504/8PwXJ83
         BDDsz2K6B6pwATY6vgYTu6wfnUe7ZtZCsb67H+Cs9P8wL81q+goj0kogXudIizhJf0oP
         t1pTrR4XjdxtfxccT9fA7Ervx7c4L3VteavuDG52gnmg6Dp4yUQk0IaspastjM9XQD+h
         wCQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552028; x=1799156828;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7oGwFurqmDSuEq3pGmcq0clph9PXximlLVsrfQm1kSE=;
        b=FAPFA+DbqQ6utTidDpVB2eBgxedI83cNSPzdhVw2NaIyI/eTtW6Q8o+eg+ZenHgjhy
         eqPx85RiCcHKfyAQMC9RAfGT5ccwfrs7I6KdWFAbmTsX51Ly7ON05gHruhLAuq3P1Xod
         ALRQR4Qlpkd8xX44P3ZxW44xs/IGMdJv7Xvz8AZ2L7/CG6RUXswuD1x5KdOxkJsehOka
         OcXmmJLGY17pwa+W7C08vazAvh5kr08kf6Y4HujYPV/SWaUdXnSq0uEZrKB7A48+41IQ
         K2OxazFOJ+r10qtmQWyHjYvikJZo+g+OZINnn5/2xObdD48sPJVXrkjyvbrGjMeTs8T9
         0aaA==
X-Gm-Message-State: AB4q+uFtzhvlOf5xVJUBgT83z5ZFcDK5Lh5bTSCMTqBIGqLtmRtOCb8Q
	eazK4bbZnMbk2dqg1voxLHQ3HeSZRFI3uifTdMXHHxqIsWaL8esrnyL3ddSsAiEnkzY=
X-Gm-Gg: AZFdTZfc+ejPvQDz4wv6XW6B+AfFCPhPh/GHVnC9adx2E5ySPFj4LIpjBMmDSms7+eB
	u/PPxL4sswgvAr/Hh8UFNQNIiVBIp3S1LSxTMw247EoXtdN21StEAXbfnyaxXONE0xepW/HI55x
	Gp1oTKzsA66twMY/RB7g3lIX5eMo4AV3rhJdQV+9cxagY4UJoXhntg0qmQbBHe2tRlVM15obri3
	EUtgI5S5IgCCSwuffiUj7DvugvjEVESq2sDwMTcwRrDHdPHOjsJSukwA35rGo9NalNkHddPHzvy
	fvAmOzlDBfN3RxKOGIwKR/p4X+8sCve28XtxMGjj+Mw3kx49ujnYFaPCxZ3rYbdqcpEa5u506s5
	cyZtFqxsGNn3oRJAIjFrOT7Q/eZiRalBEU+S88vpczXZtVq9ONLW0uHA5Y1h9zOJ15+GUPLmdjW
	6BKXiHGgvvFrLiAU0Gggf0B1UWS/qXhX1L9Y+W8ecmty/jW6cCbsAVJji/QW2A+rusUAAt/em9R
	vgG6ef/0OUh6kN5tnc/a1/BTWCC/e0SQQKoolAtaDcs2OrW8IWtOKSd+5DUeCOqKU8kUc2sMLhj
	mzaU4md9oJa9PLaOouqHhIrAqRwzGLtQOPSqDi4jYNwsItKZmusANuhTXDrVKc37BN5lG9iQ1sf
	OudQteyOj2wJe1ZL8HSupHIJQkO0JOCm++P1H33G+uA1Fsin3VMqJ4/rVzg==
X-Received: by 2002:a05:600c:8b85:b0:4bf:320e:f87 with SMTP id 5b1f17b1804b1-4bf320e1018mr151253445e9.11.1798552028111;
        Tue, 29 Dec 2026 05:47:08 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm40809904f8f.39.2026.12.29.05.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:47:07 -0800 (PST)
Date: Tue, 29 Dec 2026 14:47:01 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, 
	Jerome Brunet <jbrunet@baylibre.com>
Subject: Re: [PATCH 2/2] clk: amlogic: axg-audio: Add S7 support
Message-ID: <azO3Mem_b1PxagZb@macbook.tail959722.ts.net>
References: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
 <20261229-s7-audio-clk-v1-2-3e46e97f5e82@baylibre.com>
 <sashiko-outbox-291466@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291466@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_054710_492930_3FB336B9 
X-CRM114-Status: GOOD (  12.83  )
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 11:54:04 +0100, sashiko-bot@kernel.org wrote:

...

> [Severity: Medium]
> Should s7_audio_hw_clks[] omit the SCLK and LRCLK clocks for TDMIN_B,
> TDMIN_C, and TDMIN_LB, or restore their missing pclk gates?
> =

> AUD_CLKID_TDMIN_B, AUD_CLKID_TDMIN_C, and AUD_CLKID_TDMIN_LB are omitted
> above, while all 15 of their SCLK_SEL, SCLK_PRE_EN, SCLK_POST_EN, SCLK,
> and LRCLK entries remain registered.
> =

> If those blocks do not exist on S7, these entries expose nonexistent cloc=
ks
> backed by reserved registers (AUDIO_CLK_TDMIN_B_CTRL,
> AUDIO_CLK_TDMIN_C_CTRL, and AUDIO_CLK_TDMIN_LB_CTRL), which CCF reads dur=
ing
> registration and may write in clk_disable_unused().
> =

> If any of those blocks do exist on S7, the omitted gate slots stay NULL in
> s7_audio_hw_clks[].  meson_clk_hw_get() returns NULL for sparse entries a=
nd
> clk_hw_create_clk() passes NULL through, so axg_tdm_formatter_probe() wou=
ld
> accept a NULL pclk past its IS_ERR() check and leave the gate disabled.
> =

> -- =

> Sashiko AI review =B7 https://sashiko.dev/#/patchset/20261229-s7-audio-cl=
k-v1-0-3e46e97f5e82@baylibre.com?part=3D2

Nope, those registers are not reserved: the TDMIN B, C and LB clock
registers are there on S7 and the clocks do work, I measured the three
SCLKs on the board. Only the pclk gate bits are reserved and that's why
the gates are not in the table.

Also nothing is going to request the missing gates because the TDMIN B,
C and LB blocks themselves don't work on S7 so they won't be in the DT.

As long as maintainers don't really want them gone I'm going to keep the
clocks as they are.

Cheers,

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
