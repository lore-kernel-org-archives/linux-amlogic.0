Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A115606A684
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 11:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=09ewsUNO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iGTKdShC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nwZLbliL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=atG2OHYske3vqxM8OdL2iQYDL1tf1JRhY1shU/ynmkw=; b=09ewsUNOYj+XHn+auymJq33Ssv
	NL+Fwm+GDJMVOPfy2TyI/cJ/51q9VM+XwVbcdhYGZ5Dsv7Oj+JFC9H9uXSydKEEHhr2u8Dmv3w8NT
	cSMA6YChGUhsFp8uy338SHHFM1c9+ptJ6ZNgbWSdMF+Qg7vHgfs9TldYg/C5/Qi2U6uPwwyycm8o1
	dE3LdpAEMFd3kGxcjhyPZSidKDzwxha1hPZ69F1KUpxTlYck2rZBwJGzl7E9W94VQHajPoJzBMwzc
	CvKmr5jUj+2ApuFG8anaUE3SGSwQjmytZGChuS3T1J2Hv+bdH9dIzcDuBhdQrtP2I/qA8KoAO2cmP
	JVwAj4+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVco-00000003sNB-31Bj;
	Tue, 29 Dec 2026 11:44:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcn-00000003sLA-0rJt
	for linux-amlogic@bombadil.infradead.org;
	Tue, 29 Dec 2026 11:44:17 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-Id:Date:Subject:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=; b=iGTKdShCpv/lP+PT6N+4kIU5o+
	x7fdHxpLYVooDdxIMNBE10rHZUkJZONYQVB0u2u7LJ2Qm/boWmbqsRjTr1HjblNhfjDtkVQ9xZsAp
	XgQrqjQ6Vt+cvQ37zVyV8FCE4b8iM6/s4W5tFrgO+Q0NZQnQDXiFG0qKvldP9iptmdCKXoSp6xJ8D
	LRTaVKpsgeAaH5k+zL8V75P2g/sKTP9EYCa6u34oZGHbZEg3umrmyzdnPHAMpjhJk8LyC2IDG9qF6
	jVjjJNmUUBm3FE5XxskE83r5Fx6OzRBX2hbXD4QAjC1bjORsi5BokYQ7umQxfmFfYDnZtuSDUh/QI
	1yNBRBdg==;
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiVcg-0000000FZhP-227f
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 11:44:15 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4f16f23042fso802179f8f.0
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 03:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544647; x=1799149447; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=nwZLbliLhbKyN/ggvlXrhsaw3E0UHdw4SYouziNmKdDy08d5hFF5PVmPMOXFSWSz0N
         5C1kBauyubp8deTjO8+Bm89wmD9yuNnrbR1I113FEiwvwCTTB+It7VW83FXZEAAQfnQ/
         4fGGTOLV3a8779ttmnPEuuCAYNuwnv9+XfSrDI+ro9vBY5By/nz5/S8fvxVeFrUISqWU
         du4qKWqXCDUyoFY/98E6EnblO/JEgclJDQ0VeGy6abPZycFsrAGDS0Gh5QA+F4sOxi5i
         CJftDOsior0/JVmzD/4+Q751Q4TZUnNbIg3poo0deVvU2A2zLU5iXi8zeRdkLZT3DXZt
         vykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544647; x=1799149447;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=21OTBwmFGBDowCtzk3qFwOVLwnqg8x0kxsEEL2P0RrU=;
        b=hG4v9Rd3qSobPRBsnJidybvaBbwZ/tQuxHR/lpVwzq3ZV4FvhfCPS6BqN5KsgZcVtF
         uW5xTsB/94pfzobcUw8RNhztPj9mLWqOWuuNwJ3ZJFchFCFcC+e5H1f0aQWMg2gVmNYy
         1UvTIbQZnrT6gPd+sHWyok/9PS+g1FmwOGBQNkhYuHeqYsY4my5IRVGVgj5DgzdccyrC
         51HYAdrGdrSmw5iztE1Ix5jcUiuiv4PyEjAkPm6tlazCWsSIv8NBYc4qYeTyG21Ytm1Q
         cQLIH2E85x0L2FW6TNikyOmf6DVdiMvKeEsjD25jrsifouDqrDg0FkjJMU7zG98JP+9c
         VGvw==
X-Forwarded-Encrypted: i=1; AL+hErGaJA7DKSi55nJR73RiI9j4U3ci3rQtHWLIYGp2wGik6l9IZ46TBVW9QYjukhYf9wAPXM/0SRv9oXkWkTpV@lists.infradead.org
X-Gm-Message-State: AB4q+uFl2K7v6CWQqR3AzHTfDgxLAMAPPe56bnSKhK/I1suIEjPYO/lY
	CslXbPET1qUC+ztJzA6ahYWthCXqYdscg/HIxS9nctRglV6xf1vLKtNjX6KXvFT6hUU=
X-Gm-Gg: AZFdTZee3L/QcsgTnw01lgsaFpSv6jAGLCTNBB9eur0R9GyZsOCDNBoMKlUoBhPIZ5r
	cNa4cmnGnLFAUIRIdUB5KoV9fPJY1VyQYEgnajVwXxRNygMlL09unKeJh8a/1a37fDG3pr5wp1y
	0ofJK7GWeKQNqEVk0oqaEZQj4kw88criuPpD209TUpBUJVgtn8TFYYWM8XSi/Jf49h9xpWKAcMq
	xRtFOjNmjrf4vEOZ3L+SmIVgkQ3v5TH+WHbWf/QzsKrcPjdujc4f6rtFngHf+Rv1Hb0W4r6D5Gd
	QfuX7Ebi0fNjy3F0z5DbygM1Lx15tYix4Pihq5QV8EKffD3AgFSTrCQFy7xJahmBCWIckzhD4I4
	iWbIvowwRhHvIZz7bhXV9SuCDOUsRIGPUCwiITg4a1aJYJ07krPQjs2BeLWRRBi5Sr32lBR/uOz
	lSRQ6Ph8roo7gW1WB68RVMGgdv9KUu2JYPs1w/E6m3V8MrNELM8hPjrH/3Q4/w0hQtQ1DEBuEgU
	7IFGgurFI4EFvdEZUoNusoZp2ud76KHegzbOtZ5VFj+gr6HMmUdQH1AVmQFDawgwInejd7bbXEz
	g928NQYdQbTwZTV0WySW7iKdPCnMPGbMd2bWhTB7CM76KzA0en/0ievWU9UWkNXnzLE0JaM3p74
	Hr1c/tuoF9HdRkP4GrbIjJBbSD30Txk8bq8E3+I4tMQlvAOFd+F+lWbT4fH27OZCdWxHbNiwtcZ
	bb2HY=
X-Received: by 2002:a05:600d:2:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bdcf8b1a52mr267959885e9.22.1798544646899;
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5598671sm775495545e9.9.2026.12.29.03.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:44:06 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Subject: [PATCH 0/2] Add Amlogic S7 audio clock controller
Date: Tue, 29 Dec 2026 12:44:03 +0100
Message-Id: <20261229-s7-audio-clk-v1-0-3e46e97f5e82@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMQQqDMBBG4avIrB0wEWLxKsWFJn/r1KIloyKId
 zfV5bd4bydFFCjV2U4Rq6hMY4LJM/J9O77BEpLJFtYZaxxrxe0SZGL/Hdh1D4cAW/gSlJJfxEu
 2a/dsbuvSfeDn/4OO4wTvrD6+cAAAAA==
X-Change-ID: 20261216-s7-audio-clk-6b86ede20c3e
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Chuan Liu <chuan.liu@amlogic.com>, Jian Hu <jian.hu@amlogic.com>, 
 Jiebing Chen <jiebing.chen@amlogic.com>, linux-amlogic@lists.infradead.org, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_114413_271853_44F04644 
X-CRM114-Status: UNSURE (   7.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds the audio clock controller of the Amlogic S7 SoC
family (S905Y5, S805X3).

It derives from the S4 one, without the clocks of the blocks S7 lacks
(PDM, eARC RX and a few others) and without the audio top clock
selection: its gates run from the bus clock, as on AXG and G12A.

---
Carlo Caione (2):
      dt-bindings: clock: meson: Add S7 audio clock controller
      clk: amlogic: axg-audio: Add S7 support

 .../bindings/clock/amlogic,axg-audio-clkc.yaml     |   3 +
 drivers/clk/meson/axg-audio.c                      | 134 +++++++++++++++++++++
 2 files changed, 137 insertions(+)
---
base-commit: a4b9f7723cd96be08908ebf3928efe5c3a835884
change-id: 20261216-s7-audio-clk-6b86ede20c3e

Best regards,
--  
Carlo Caione <ccaione@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
