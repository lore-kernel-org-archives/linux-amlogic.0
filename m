Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF104606A31D
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 15:32:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=h9HVfoBu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g/6gNPy0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=liOP0J4TrefXQAHEhJddDNTxpAQYHGY4wcOAqurVip0=; b=h9HVfoBul5NiWVqyddTgp5yp6v
	ckZwFI8e8CsigXXX1eanMK3HG//fCrVDunP3BoZ+ZoEiUNWnChanobBELtTSDDudhBjxQl3LvJszr
	2c83WecYp6MH1Wq4Bb+qWSbAvgfKh7Zq3OtkPXsjFLaG/uvDZ6E/ZAra0uBai48hrxmiSw9iw+tDP
	uWNdwojEu9rYcIX1O0pg/4VqLlsgW+y9S5Gd1Y7snrRqeIr4hk14/0LYAAUjHs1tJko1554payrNL
	cnHfw4evEiRpF402IYOg/3CpUSIFsdwc1uzkv7sSrk8ouJy16qYik0TZfEa8PWgDc3JQxrCkUdNWs
	HajYN2fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82Q-000000084Ma-2KT2;
	Mon, 14 Dec 2026 15:32:30 +0000
Received: from mail-yw1-x1135.google.com ([2607:f8b0:4864:20::1135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd82C-000000084Bx-45MB
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 15:32:19 +0000
Received: by mail-yw1-x1135.google.com with SMTP id 00721157ae682-8b10d24345dso30289977b3.3
        for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 07:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262335; x=1797867135; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=g/6gNPy0UFqjP5aPUUuJTpY70qsafd057wyp/6Dm0zH5UmHAy2b4IE9DwpfvMpI4fw
         yYA7gmJ6msutOXpLdxHIM9lmFLivb4nbMCOADEJxF5oZTv634Y2Zis4sZI/15FElsSuL
         i15uXMBnFh0/3kvN2lV3LpHeCOTdsE7gL1sm6VVUpJQQTcFoPYGid8VRSunzszJGhsFf
         xJY8RnGb3aziSS1YJRySa+yoo31xxXynObzFNYFsTyjhmbEwy1lhKvmvNNdMhR1XDzJL
         dNkmmEskVvxdlBQQVJiqmkoTdRVFKQrItQJMKw/mcmwKiz5FVbmJ1zT3WmycdJiD2F8Q
         KIUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262335; x=1797867135;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2yrW99IQ+lODTit7YRArHC5EtvMxMm/59yZZ/MaUU4=;
        b=Tk8fHUS042aXybF/veRQzJlZVHWtNxzYI1xOVd7sjTHoRI7sNpq0kyBQWFRPPK88lI
         GvTHZ15Yu4R8SfXlNQaUlwowGXk14kjVPMAwThfuW6IcUPT4e3WXzTzaCSkmCuRRo5dv
         Pum5baooS+nbc+ibAIqxhnpf5oVKpYYgntnfArtAIbSjCrYAU/KnQJPV2ahW1tp8hNIs
         czJRtuIeiOTgi1zJEmfoe9rxFTtfDFbk7RC/8CMzUJW8n8g/cwkQc0EizRrprIQdXr9j
         kVNO6g5tTY4enWHWnq1NMBOQjkeo0lvEb7rqTCoqDwyGI2CGZe59Lmop/CjOW3iGEwEV
         hTWw==
X-Forwarded-Encrypted: i=1; AL+hErENZUAYHra8nE4NSyVYuxMlPiGULb1snupmScDPS3Ygjln+i8t6EOxSryHrI7Y99Wmmyax9GLGP2rBRtEMz@lists.infradead.org
X-Gm-Message-State: AB4q+uFpJVjKRFin4dPsSVZPPMHRG/JwXVfUvw2BYNYHQsSMxAoJ56YV
	GhXCPZu7S33G9qZhXh+9YMKbbXIxtp229UVbg1Q2ou/8Q2HMdQIp4zVkqZy0yqss3DM=
X-Gm-Gg: AZFdTZelNbFg8XKCXt/QsNyvailp/Fyqp9bAdRO1f2ZjFIyddVLCsAK0cG6wLGWZ+4E
	dg6w9QZZTwTpkNSexNqrAcaoqcPbQWCB8SnHm+3C7ZCXTGlA7GxoYEnxWmfLbhzlZ3RpCEO6SQv
	Ln/rSzIQmqXDWXmxNIfvJjrlh/rV4jZij7e45r1tmUReYONgow+S4b5k8DZTUXm8umVXpj/ktzE
	Pjq2jHOVt3SEWGxgEt1uz/a2BoJFKsInQ3vO37Hzi8uWdh/VTBs5YLplUhgbmxpr1tPY9O8ye5Z
	r2onFLPfmdBGk//eoVRRXFxDQlNEVZmQs7KP9TXMcFeXJu9flIEP5RBd2jHDl5y2nv/LYwyS5sX
	fDNFusitKyhoRDK+w/Uhih8L/cAGPtYqX5Mk973rlhF3WtSwonelMeXD3TKkMDj402VSI4eFN3Z
	8IXEx1HEJbgghHv1LtR6Ke87EVqtk7Lvwy+6NEGfLElqUEPjdWn7rmsncTCQ49HDdevr582dqg6
	7z7XPMXnD5Cs0CROs/MV0kYJVxM2/hGYY4I3upnFT8rCDAZaJjB5HEu02+iDTF25fTnu2qd7E4P
	ryZeJmbejziMR4KG71jCF5dp1nbzcME=
X-Received: by 2002:a05:690c:348a:b0:8b4:dc5f:a85a with SMTP id 00721157ae682-8b77766657fmr28967687b3.63.1797262334686;
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:14 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Subject: [PATCH v2 0/2] Enable NPU on Amlogic S905D3
Date: Mon, 14 Dec 2026 11:32:09 -0400
Message-Id: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/3XMsQ6DIBAA0F8hN3sNYoqVyf9oHFSOeomKAUtqD
 P/e1L3rG94JkQJTBCNOCJQ4sl/BCFUIGKd+fRGyBSNASaVLJStMvFQzrtsb7R6xVnfdWNXowUk
 oBGyBHH+u79kVAiaOuw/H1afyp/+mVKJErWUtbe3co6J26I+Zh0C30S/Q5Zy/J06AS60AAAA=
X-Change-ID: 20261203-vim3l-npu-dts-72569d296bf0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_073217_014247_5B90BB7F 
X-CRM114-Status: UNSURE (   6.97  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Assign the correct interrupt and enable the NPU on Amlogic S905D3 found
in Khadas VIM3L. This NPU will be supported by mesa's existing
etnaviv ml driver with some minor changes:
https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/47056

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
Changes in v2:
- Add Fixes: tag to patch 1 (Neil)
- Collect Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com

---
Daniel Drake (2):
      arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
      arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable NPU

 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi             | 1 +
 2 files changed, 5 insertions(+)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261203-vim3l-npu-dts-72569d296bf0

Best regards,
-- 
Daniel Drake <ddrake@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
