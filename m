Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED09606A326
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 21:47:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ax0L/R4w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JnJGCsfSB+d+4TxpUfDqRcK9UiU/cYq9c5mbvQh9zo8=; b=ax0L/R4wbwuoCC92UaJ0O9hLu1
	O9E0dYnKU5Cq3XGQulBUwAzts5UQym90C4KxetiqjVwXSzez1kXFtBUCiasruC80Ql19JgRRvr7Bk
	tdhPN+1czZURRwYGVMhYWdc0GUmvjM+zef9yjzkiR2ENbDx46Cmfu3kdWUQPxaiiaXVNnYGWhk1H4
	V1TIQZADZTTEX6q7b3IzRm+tkmzjpGJr/3PG3tra/SWlDikBLfVe4E6z5EcJAvo0Qyao86Im+ij3o
	ESrXAz1cXFOtZx7T/O2j1AVZD+eeXsOGX57qVlEo0huYy8saH9dGvqX8YHjAFXciRUaY7w3UXRpfd
	aATjgfag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwq6-0000000FFua-0eO8;
	Wed, 16 Dec 2026 21:47:10 +0000
Received: from mail-wm1-f42.google.com ([209.85.128.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdwq3-0000000FFtx-1O0l
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 21:47:09 +0000
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so801645e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 13:47:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457625; x=1798062425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CukeYUDb99ckCA74RGFKI1yCIdcyM5REeVdGXbPoetA=;
        b=SR5DB65UcX9+ehxU1TciarTKahtMA15mldL3DCpiQFgwQxcCofM6GSS9HUWm4+B4WX
         H6rzy0zYs56E8/zo3OxC43vw9g+15f3Eltv/3Rul0bSaz6/MhyDHH+0ygkesFfSEJOcY
         SHBT1tqQTRcrC4dgP6V/5xKuz596wnc155KfdGJyk9RDtmuhMUWWJ/SNtdVH2g3rahH9
         z3kGD2kmDycubkTB2OWAdp8iH0hTtbCFiD02Lno7x5qNkC/FtTIS/L8J7bAbI7sWBvu3
         YPzKGM/l+c1Y3UMFoEqKW8wTqAWG9WslSGvF0l+d5PaFa6Cbtes20ZQpoRXv/3+ttNn2
         ookQ==
X-Forwarded-Encrypted: i=1; AL+hErHaKVbfxSqf7bg0IMwf3rF9XOpeBIeyOimeDUBPM3qKihdGxx3iugz7/fjEEhf387XYjIFkCCibnzGQYoyD@lists.infradead.org
X-Gm-Message-State: AB4q+uFkkVww/kUt2l+gq3waYY59u5HVfmWjgOANSbPSsqIMJzJohxzj
	Np1DN/+B3tZGuqQJiDx1hGy56bRJqEBJ1GJz14JBfZnQ5rqV9LIcCrCZ
X-Gm-Gg: AZFdTZfpLHptGj2aKfIBK+VEUyrvifxczUXftayuK3kSCjkBL4A63at5WT/R6OdYlfd
	zqURDkf0ahy5iWJ6hVfGNLK7ZR8hMIufj7YflCLF0YeoxPtrsT9G4HOKfV3CoMl78ul4Jiurb72
	n+KZfnBkkaci2PZhpDwVfwcDb1reiQeQxcEfUtPRcgfiei1IIpOjS4kkJYu6cA1YWjyThy84F8q
	tGSNjm9nSGhLV7O5cDw6DJADBb8BugxY789Z5qVlZJwABJw5QwlOiMLeK0jX62LwQfEelxOsrI9
	zy+nyUnrbRAto9+MHP+6qOMWlRvwcnj/bc/jvbKQl7aEAWZlRt4RTzLm9p/3whHUtImOabidz9G
	E+VpZpsSPbo8ywr6cIGI0Gg2+jFq/1BouJrPE2ghuxSqv5Ijw2CcOQI7Oa4395VctLF1zQzwmYw
	bG57jy13kI0iEnS/ZcdNJosMwyIfUeiZgbeq2M0zsm1xMN48Zq4/nqZd4/Jw3qKX/PtHrHHOX9z
	GR5Ayku6zx9Z0nlWjSoatSPNyXV36yrkh9uABmlzATNTITFvhTuUbj9LzxwoHy3mWmtkGK+yDY2
	UO1OGl3NrEz9WSTeEhqOliNy1VJr7pTgASlly/7sRD5jcve9Bg7ObCoU2Go/Ek2o//7Eq8R+Oxs
	okCKyoiWg+EC4pVsFaQxAkjirGvnjpZJtRWrGXgWpYf3Rmw==
X-Received: by 2002:a05:600c:4ecc:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bd940be0a4mr66132235e9.25.1797457625044;
        Wed, 16 Dec 2026 13:47:05 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e6c73sm8493886f8f.53.2026.12.16.13.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:47:04 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	linux-pwm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v5 0/3] Add T7 PWM bus clock support
Date: Wed, 16 Dec 2026 21:47:02 +0000
Message-ID: <20261216214702.1919282-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
References: <20261214-add-t7-sys-pwm-clk-v5-0-72108de3dd4e@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_134707_403760_CEC6D5B0 
X-CRM114-Status: UNSURE (   7.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ronald,

On 14/12/26 20:59, Ronald Claveau wrote:
> The PWM controllers on the Amlogic S4 SoC have a system clock that
> controls access to the controller, in addition to the two input
> clocks of channels A and B. The A1,C3,T7 which fallback to S4 have
> this third clock too.

Tested on the Khadas VIM4 (T7), on next-20261215, without
clk_ignore_unused.

Without this series, the PWM A/B bus clock is switched off as unused at
boot, the 32 kHz pwm-clock for the WiFi module (BCM43752 on SDIO) stops,
and brcmfmac fails with "brcmf_sdio_htclk: HT Avail timeout". With it,
the firmware loads, and WiFi scans, connects (WPA2) and gets an address.

Tested-by: Lucas Tanure <tanure@linux.com>

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
