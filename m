Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6CA606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 08:41:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cKudC5Cz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=YqospcM9;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZojrsPOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sXCBnghrXJR6R/2T0LNvFEB1ozGk5E2ovy8B2yf42VA=; b=cKudC5CzH6RyZznbDM7mx588+X
	8uxH+0b1t4fnNUzaKNXJpbSV1tgKH19K9b5LNtxzJPKRHDCPLKQ5SoK1zjGhXSf95s9bpIz0EZXUI
	doij3AidDJMdDVriNNuBtoICpucU9cKImW58Ui9wsOWee3D204/WgmPW2c6dgMSJJWBFiLuPpAsrR
	VSFU6TvKjzYSceewNqjAFEABH8Vhqu0iaW/pP+3BKZG2B3qA1oBiRHzTVoya1+NYWxOFl+usVJkAA
	KlPGIsq2hJpcCmLUjO22gM7ppAsRa/mjUl08vn/Q4A7lVhjGySyc50rQDLLyruy1mB6o0HLZhCG3h
	A7lJUglw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJQJ-000000074Ca-1vCx;
	Tue, 01 Dec 2026 08:41:15 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJQH-000000074A5-2esm
	for linux-amlogic@bombadil.infradead.org;
	Tue, 01 Dec 2026 08:41:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=; b=YqospcM9CM9Su9xCT/oVkIieHt
	J+XDZr2+r9zzVFkAdaIlxk1fYQyIYLzJH+Z2Q3K20HOk+LvYXlQp36nr8ooTETFzzZr8aMlQqPUZz
	rvWhg2E6Q0uWycVEdfIcCkjYlfRk7uJG8Cn+LudGTKnjFjnrsUfxlYN68dPKqMNxA6olft3PxYObF
	z3G5rx+7fZjTSk/svhOW0mYnehHiR1pJvzmZ6Fb1g6HhpCWXxny9LuEdVpRGUgK8ONOj8qgiQaX0P
	BGPtCeXwGGHJVQnQevAK0sfA9o5kGCNLYAdoAsKUuvS/e2+gCfYa9HzGHzYZn+JT5EPcIg2KWQYuY
	E2UunXqw==;
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJQ6-0000000G019-3TCo
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 08:41:09 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so107691625e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 01 Dec 2026 00:41:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796114159; x=1796718959; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=ZojrsPOntKQLPopHOkJkNTjzWFemms7HCdj5sagV5tusjLjdUQNm2inlq72av3o96T
         alXHCOxEYsXl0u5RZKI9qBeP51V0kmI6xfeiWzPA70jMgHTaXHPFOZGeXiyOAXqg/HUR
         get+MUNMEAk/8l+f5QA8G69+aFRFuNeViBIqZ2PDR6BHCrWJK/n7UzqhtokGy6LwN4HW
         7Ev++e/awSOBfkG3kqGBL/sAr+RVVQqAawJztuGm2Rprf3POz0f9I/9upZsEwhNXTlEl
         opwpbTH2Ho5I9MI6WABDRs/ZSbbKe/CtR1zfpM5Rt5M8cOd4m2vjek88aJdfzUHtkcW/
         xzbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796114159; x=1796718959;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2TPP8Uzz/WmCJ327elo/QzK1pM1Hd2eYmeph9hNYC8=;
        b=OhbZc7Ba6MCBK6RUYXnGZLEvQ7kXa17q3CTnV3teAgt4E2UWa/8BOOGZedla0zYf6B
         MQ8Ay7NikVtS43xAYgoqAGEh6ibNIpuVghQ3VdSdqpKT8jLg3tKB3H8w6inUKho3Mvc9
         6X9qXb+fXFXA/LUIyWcnUxsOg6jBnjq7OdghzxalWnTssuUlu62CCgwgpTaeRHhAouNy
         kAaoglQfamp874MLADFoINXOgXEn+q7po1hUhPerKeg8l8kb9tXhltIbLh9s9FWGe+Z/
         azQH0qTNqFNNwGiMr6mWyCJTDUmbu247d6aMjZ54Y7UnEzWQSdZ5/UQbq8tqfwl0Jovq
         Pifg==
X-Forwarded-Encrypted: i=1; AL+hErEVkvUH3OK9CTJ+tFQ2jEFGtvqb0Juaithv0nbVAL9iAMH+cYrPXUb6CwigDN1XAP59AOo0U1uipJpEU1WP@lists.infradead.org
X-Gm-Message-State: APuU4Z+kEVIkrOs7ql2o2VLIfbsXiFzNlhnH0hHBLKQgZO9aKSWReIPE
	rZwcd8ioRJEgAEtQP3JG2bR5qLntos2wwb8sYyJwQ8wI5wvKJd90xUaH2BwSTN9TwRk=
X-Gm-Gg: AZFdTZcW9W7KbL0c4vOnhtP3461ntL1mcpWXSOtdv0Hw1HAWuNsrUzXCJQeMtwISCJj
	HzcukD+627tDZqEPXx2pSonmeJfvCwkxnJP0gR0bmAJqJK35UFV/D4bKN3OsCHOWa2rER5ACmGO
	oe1rD0NCIO2u3xqXQgTMHZCxTRixYkMnV2XLUz4Yox/8nLu3lc+lqTv2j0pG0kqxsj2sI8p2pS+
	uybPQwSuVV6Ec7SPs7ojChr4BF01OWHRub+wLmb2Zt5Bkvoe0FxComdST27S/P3qpGJcnDce6uW
	dVRJNV/KKxrF9sdyUPhmICZfaj0Py+ZOcO3+R2psyW8RUT3buG0Ds5hQ3c5gPKdUr7v6y/el7bv
	XWSByZjpnmrWnFkXQVKWgOoO7mc4s/jHtEQzv8xBnTEuggCnSqx9F/X6oSKMzUrqK9rwB4+h6t4
	yYwmUI+KayiG26KfQq8kBMlcQpChZKXrpVxH4eh7TsVlRDpXojRXbmBBD2cdauCFhmZVF7rc0o3
	O82z4s514Kmer7+Is00fSubvMvNo7W5DPZF/r4C2abYeQXOpB04COwPRcGTi9k/heRgRqSdsc8u
	gg9Q7T5P7UYcCnvS2w5zsQUsFsuS/1eCAe+4jMpCODxZEHjWysk=
X-Received: by 2002:a05:600c:6290:b0:4bb:741d:eba with SMTP id 5b1f17b1804b1-4bb88824a5bmr700864045e9.13.1796114159099;
        Tue, 01 Dec 2026 00:35:59 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf630esm71431161f8f.16.2026.12.01.00.35.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 00:35:58 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Igor Velkov <iav@iav.lv>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
References: <20261019-hc4-rtc-alarm-irq-v1-1-078fc79e596f@iav.lv>
Subject: Re: [PATCH] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the
 RTC alarm interrupt
Message-Id: <179611415847.3268139.9661846038823876647.b4-ty@b4>
Date: Tue, 01 Dec 2026 09:35:58 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_084104_627052_BF9B4DF2 
X-CRM114-Status: GOOD (  11.14  )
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

Hi,

On Mon, 19 Oct 2026 21:52:01 +0000, Igor Velkov wrote:
> The PCF8563 on the OLED/RTC add-on board drives its interrupt output
> to GPIOX_5, pin 4 of the P1 header, but the rtc node does not describe
> it. The alarm interrupt is therefore never delivered and cannot wake
> the board.
> 
> Describe the line as a level-low interrupt of the GPIO interrupt
> controller.
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/1] arm64: dts: amlogic: meson-sm1-odroid-hc4: wire the RTC alarm interrupt
      https://git.kernel.org/amlogic/c/49db8ad2807a09ca535c26eaac1b4dfe13b8db9f

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
