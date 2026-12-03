Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B6D606A332
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 09:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XxXzJa39;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l9UC8Clf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GEAbB2kO045wjzWsNkm1MWV73pi2hMMP8jLlWEwtPyY=; b=XxXzJa39eoS+EM7M/J16RF5+ok
	XZZMsmprYVqALVFa4PnlBXtPFAhb5rxw/0E8ILeim1cov9i1KhA1jp5PFJwFX+UloAXDtXZtidLox
	R/n1nBUcpVSQIISFTAAWj+JXROsGJD8sszv07B6jjH5gMqu9qIOM8CmBLv2cwB8+mePhbAC1gFrvx
	USSZal6mK7ZtQx7eZJV6Yzo7nyC/P2QWv68Lb7opZCBkpukKiFRXBselplExmPTuRGPYkO+iNDb2x
	JeRTRmc0tMt3KXaHJuxmxLAqNvCoJaqMcaOfu+GERnU0ISXLMe2Gjke0hokm0PtxJZOvh2YNMQkit
	LLayEIKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ33R-0000000DyeD-0NZo;
	Thu, 03 Dec 2026 09:24:43 +0000
Received: from mail-ej1-x62c.google.com ([2a00:1450:4864:20::62c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ33O-0000000Dycn-1QdO
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 09:24:40 +0000
Received: by mail-ej1-x62c.google.com with SMTP id a640c23a62f3a-c4322d310e7so1426634866b.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=l9UC8ClfhnZTmIGKTbWVTdYF6HnqoKzWCPK5ZvftAsl2VyGDwhPSEJIrLaDzxYwhu2
         5kYFZvQHLiyx7dNPXNzJ1hAoWFJfPQiM4F1Hn/dWioBBkuLQ2p17aLGFMWc5YpTY+B5G
         In0kXEPnjnm9sWR8jmeknDOgKgjZPH72/J4V/BpeMaQQ8lM+niIh/khqA/yhsKCs4MlY
         6iFgl4e67iOzPGxaxxucrId5IdjMU/etN26+6iM+/XCFYuRrGYOoLOSUFoZGtHQnCtkx
         KT7en2KKbrRyPLSc3VWn4kWw9DwbgN21JJFrUCPTIHSFQdSXlTf0Ic45L+XnchoqlVZE
         7zzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=SYrJ7vw/YHqB4iNV+AuupEB1NSZq1LYN9QgdIX2/6DFnM1iSKvufHE+DYXjK8HBt+C
         1UbRJXSZFxsceL+OF05s6bKLumKofRX5riUK+9ZbVXAiIZg0fIf1kK4q7D1TVOMjj4xQ
         FyD8wjK3+HJSJVWYcmjR5Tgh/eoLAiK2icN0/wPQLzFKWGkCjeFFlnCy0MQHdnhqnBtR
         h3Ik8GVA1mElvKGCzTEcmxlZ3D5ZHVjuRE3Htbri3Ivzdn6oWUSZPsCsIAqfn9ssID2P
         jPkQEZAGqjYVe7yolWUFyTA+wjtE2Aoxr9nyn7zyxt65jQfC59a4p3m3p0yhlQngPoqR
         wqZg==
X-Forwarded-Encrypted: i=1; AL+hErE5K+HgjY0viqoTB1vLu2+uGmynbR+hlVmSelzwumZPOpJAwxiWbyhRjymA5vWutvvxw4eERTGYwl5yR9hx@lists.infradead.org
X-Gm-Message-State: APuU4Z9DGUo6hPBMoNrIv6/5dpqX7/WZ8nKfDAfPY/8aWPgaJi3tfuR+
	LaQedHb6MvNdtFp8fvspUFd5l2S1VLLDglksTqY/Di8j5fXRIAwd/STCtlHCo1A9rQU=
X-Gm-Gg: AZFdTZcxjgjrtyONEylyC17VDy3H/d5Do4whjj+7LEtUEjHxi8kYg4+J4Ub6Aqtr9kc
	mi32ylWGwG/mtiH1n1Ak5hYpfJlRIPDmn5K6L9u/AWzCvFp1nk9v6C1NHZJUWLx0qa5yzuODAPi
	zA/Xag9tb5SfeHjqsiAYQHjsor0yWkqJ0D48JlCUy1SR3zAwAY2TcPtmr9OAw5ph8pNGR0isVvI
	qsYM3thYlfzmlpPtDt8Fo71VJVFi8T3vqM1zsK4jdw9eUAG9lXzAskhz5STaM9iFjH421NOIe4P
	JJQ712r05QerRh7AUnLgP8YU86apc7rbvJB6xICXTnWpFu1H2w4r4WL/qCrqA/mP8vucdwpZueZ
	A2yQHNh5aZn1i0mSBe+Fy3B4tdqy4Iz0veRHujxY4virE3OfcSn2jVDraD1L0PmCQDsDyh99AV3
	7XjwVFHmbQCJhSQf8IwXjbMOnD0MUBoZWsvwkz7iyEKgZnQ4MzfIsJHd056SpiZYBO8tIFHmK0g
	1uIGmW375OSbV+mCvAGu9kD5wSQTYCqbTltmiMZtQUr8EOGIYX3pTK+NELaXTzjfd0I7JQUbOsH
	RWCwwg8Hc/5uZ1uLcYVD7UhyI6zIH+OyPAFmI4Zhtku86S3a
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_012438_404870_D35AD3F2 
X-CRM114-Status: UNSURE (   5.40  )
X-CRM114-Notice: Please train this message.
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
