Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB983606A6A7
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uGc9fZgB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aaIW8ySp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4lHzJaroFo/vtcZbW3YLex8jcczJ9LT5ojwoxQu8jE0=; b=uGc9fZgBKlh74UPyOiBx29hIbH
	ttqHLwfppVfakUOSmGl2hiDl/fsJ9oPeEqA9BNWZRQpGaTXjkjHPrV4bMLrwYLuJyW88oMzFVtaVk
	se+qd5G5WfFbFpb0xwiaS+5KI/4I8sQfr2D0MpQN7eYdifFuZYO1Sr648Kc0Z7fAhpa6N9dTk2lCO
	IjbuM/iOzoTNa0vpvXcJn2hrlPD4V9tX8YAixyIB/u1+653k/xo9NgYFmAtDVriSoGPqaQBMmh8Gq
	FGoU+gERuBYdXSGHmjKCw1bmQDyd2eyHEZjSuA2idzV8BUmHewcKMFORVlYC5OQnRySH2Q1kxvo41
	WT5pmn2g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONp-0000000H3Bt-2F06;
	Fri, 04 Dec 2026 08:11:09 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONi-0000000H37Z-36uZ
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:08 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-492690dd5daso495237f8f.1
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371861; x=1796976661; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=aaIW8ySpZR6AIYDK/JQyLsaH6jBfa1UcEW/DNSTokvf8f07KJR5o6zQJVJtQHo/nV0
         Cf1LoYVoQCWD1d7cx7NafdESEpP7K1RUkxAqQE5H4jikJY8kk/SirhqmYp2WrJ31onGt
         3jdWEAnqkZ2qFfgfuuiE4rVbFFNH7QOJ+iUuIAz0dcLm5UutJpMNLWF8QG5b0M3crL0o
         5dmV6xN3JKT2x2tQuteX8J5NXC/YfRkt/ZOzsW2yD+LLZ8/kFn/nfo7UDWV++oWl8Fqh
         zia+H1k/JMBT3ToN7aIr+GndZhj1zKc50L7mqmGvFXWmNTXylby0VS1odtetmC9BOeIB
         O12g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371861; x=1796976661;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=d6mGQjaPqCjItX59xPTnixqbxus9BqAUNuUKbmIosI4=;
        b=zCLAACLekwc/nvz2wXnmehNJiWUFsqIIj8ZrkkNFb35n08yaFAvLLRwSyPj/f2eNYV
         hrDyjYK2hmwcMqcARw7r6oubvEFQaY2Ic1Zv+75v09iBwSQjB5OmC34OGeUp04d6cS2B
         VZJmKUxTTkBaTBbkyT6wXvIUTtc7zPIW4kUwAVrcWKB2ZFau4ONRSWc2U+O2aHP6Z6kr
         ModRvAawdw2S5USWEOAiJMVXi1u2tY/ECGhYssl1I0dmBC9tb6hWW6yRitm/MCvXWVRP
         SAbupSdHPXmZ9aS8j0NCctl/nVjPRB/MNtgxoahZxuX3OqMQ4MXMUKMWN0VFbmDvUPF0
         yxbw==
X-Forwarded-Encrypted: i=1; AL+hErEMDkJMMG1ck9Q+8Sts5bG3RBGVFteA2qnhEabklkI6k9ViaNxaRuj8oRchG7c0qqOIGolFMXwdPeH0ZDoU@lists.infradead.org
X-Gm-Message-State: APuU4Z9JkBvLTlmGq0n6lrkDwLud+DtO2WDfMC4gN6+72XaTesh4Apbz
	yOJz4jKUnJUCGOQy5i/2rx23fdALI2ViiIjC4LKLLYmT9LPuovrP21d2jVWaKoRxDtY=
X-Gm-Gg: AZFdTZcExDlVQe+P1OReRrvJnYU9qiVVtSxdg1GBLvHAbpN/8mWsqkxWIO7D1O33yPE
	aOSD9fjufzcB5MzZ2Snd4NDfLPdmAs7rZQqBMMqwLjrP5fARUj8iu9SXNvAFN3OHXCWATgebvHy
	Qzw9Rtl3fVs8bA+1zXFVKFEySyEjXXITeww6iI1uU1DaAFmwzUoiDtqciUfutAi93X363ZzCEq/
	8cRSSvC3nLySFkBDw+9rt3JHnkXiMXIZXUokVO8IgnUDriPziANsxGufWtGSwSrI8fIwpaWWw71
	fJc4KHK0P6YuFJp80apuA7Dsg0gSfm6k8hywa0U1kOOnIeQKa9q+yuOOs7DZmLDMW7f8qtqKsVi
	5OyBD3atT0/YoJuoToWk81XtjHU/aGi++xhhQz7vIiz3ABKB0jfIe/L61Nnb3/hyx70PiSiGAwJ
	QUuPoNm1StsxD2kgg20CYpD/GeuNl1PpGM6iUAcwipxtVyErugWV9SqJ/Rc++6mJp+F8JRbra6K
	EsbgDosJYv1QHguCX4bOb+z5ctgr7fVb05xrfKTLyUuS7HiWs75n3PyOvYmHi3lr2n1tYo+mUHB
	b7nomtafwz+r69z1om3BOaA1gqA2UVPoOWZ/0aem/WI4m/GLkr4=
X-Received: by 2002:a05:6000:4517:b0:4ac:f59:60de with SMTP id ffacd0b85a97d-4d1e909a659mr1606345f8f.18.1796371860846;
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v4 0/9] drm/meson: add a second RGB plane on G12A
Date: Fri, 04 Dec 2026 09:08:01 +0100
Message-Id: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOl0EmsC/4XOwW7CMAwG4FdBOc8scVpadtp7TDs4iaGZ1gQlX
 QVCffclsAkJJu3m37I//WeROXnO4mV1Folnn30MJTRPK2EHCnsG70oWKHGjFDYwco4B9goJYnY
 I2BjVk7ZK2l6Ur0PinT9exLf3a85f5oPtVJl6YSgzmETBDnXl0gijz/b5d4DAx6keDj5PMZ0u3
 WZVwZ8aWj7UmBVIINr2qKW0KPnV0OnTm8RrG0dRm8x4I1DqRwIL0VNDbec0Mso/CP0PoQuBdtd
 tOtya1rV3xLIs31GOK6ZyAQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=3024;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=wM2TZD7Q5KNAVapJxSnTjKaTCi0r+askQaA3vrgnlyY=;
 b=qsZm0ipcHqqB1fRMhw4GWqvabEDz7Ynw4nQSrrObdKHAI2jne+x9vDREmdbmcjn30kJgesxhm
 e1ehfV3ivWcA/UOEJPIE6PO2lHdtl+zxEUEDPm1XPD7IlMLbh04TNb7
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001103_823022_59FF414F 
X-CRM114-Status: UNSURE (   9.99  )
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass. On v2, a green 100x100 OSD2
plane at (1000,600) was checked against a border drawn by the primary
plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on drm-misc-next at a5646fb87c1c.
Built for arm64 with Clang and W=1.

---
Changes in v4:
- Reject unaligned OSD1 framebuffer offsets.
- Publish page-flip events with the pending updates and clear pending
  OSD1 updates when the plane is disabled.
- Link to v3: https://patch.msgid.link/20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com

Changes in v3:
- Rebase onto drm-misc-next.
- Link to v2: https://patch.msgid.link/20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com

Changes in v2:
- Address Neil's comments and add his Reviewed-by tags.
- Keep the AFBC preparation in the OSD2 patch.
- Lock the legacy CRTC disable path against the IRQ.
- Split out the OSD1 pending-update fix, which also applies to older SoCs.
- Bypass the OSD2 RGB-to-YUV matrix on DSI.
- Flush OSD2 only when its plane is part of the atomic commit.
- Document the DIN0/DIN3 bypass paths and check an offset overlay on VIM3.
- Link to v1: https://patch.msgid.link/20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com

---
Guillaume La Roque (9):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending OSD updates with the flip event
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 172 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 408 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 495 insertions(+), 252 deletions(-)
---
base-commit: a5646fb87c1c70c9da9f2f173029d5b6cd4773cf
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
