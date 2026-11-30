Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 319EE606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 21:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lfkUMDeK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g4GQwuCS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ir9tb0KyLloNG3h3wozIDMhtWvUEQ0NT2PcRNCNPoRE=; b=lfkUMDeKtH+Q+VOXDVbJyEGqEx
	q9qdSL/9ieMINsV6zrYSFpCdNIx8oedj0jFHq4uDIHfeIRNl8A4S7SMb/Uhi5xv3CfX8+Buu/EeW2
	bsDViiYqSOCIKz82v/409uIsUESWB4oSsrK6hDgPxswWYOQRHzW7FY1rE3DELaqCKxFMbgCTQ2V2l
	vvvGRR2rvQZqB3Pa/LIeKPMu5fERw+rvjqlLWPmSr7CtgH6MgjApDu0y1RnXoX76mRrH6eKjFbbTa
	V3EogoBZSt3R4ehRZa+O94BtKpgMk1k9KgrF7PfJ2MO70FWaTIeV3hHenojmy+zgUsX1jSgnEj0jy
	OowaVVxw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Og-00000005vND-3b0q;
	Mon, 30 Nov 2026 21:58:56 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Od-00000005vJw-1IO6
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 21:58:53 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso4910155f8f.2
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 13:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075929; x=1796680729; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z54qtOrzfBvnxdyryZfADGkVz/230wtlZzig39XkqFE=;
        b=g4GQwuCSzFQxAb+7uIIYDRYRtk7OI0HDIplB/avV7TUWWP+ssSBsdpdnL7HHkuIkeQ
         HqCB7EHTReTX/uQkjmXcyrPSiSxPObJUXSGXNV/qwSmsAD8Qf/gBkhwTOf0wyY4KhQHd
         AKXjUSKbpOTk6BbY/QHZ84sjXLDX8vD1wqXUFhP5XPWwvj3gJzG8P3K4ih9bPC1jo21o
         qO5YAByvfuM+nvtmpmhl9I8GdoDI7z9w/g4Zi+IDu/DTjSBxp3e0zH6P+nirWjqwK+Yd
         eFGaEs/tvDd54zNCAi9kHg8sxw3Lw08dQ86tPohy+gLLLviFlmmS5OYH2ILDyPvh9Qij
         P8bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075929; x=1796680729;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z54qtOrzfBvnxdyryZfADGkVz/230wtlZzig39XkqFE=;
        b=MVZWDYWVYcs+MyUYLan6MJMGiTEyVqsAcgUMinMmC+tL55v++paopeZGV4jIsVYw96
         CQXxVTDT4307tZGIEIeK0w+xmvkUhI779GliCVKjwIPTDa9z2b5yKJLw1lUj13WZt7g5
         5ZDMI0V+hStN/bgybVnwy/0xYBNtxr4qxDv2JaYJGaflnnd0bscRO7SFu5gkYsMsJ4hw
         IioateDvb9bc9CrU/KtmkwgEYJq399oq43tVCItVegB1TRDKcw3IMWArnUWSVnt8AjMR
         nv6dPiw7eHcLOhLvVdEzu7gOAqwi0wwp+wofUp6JSciPxCMI9SFUgcYqdFWv8RWhlNeH
         Q9Qw==
X-Forwarded-Encrypted: i=1; AL+hErGkGdoZeY39YxO9t1JWlIZEKp3Te+rRBvz/wszaii2LMJNqiWAxDLtjWk9zvrbc4IY76TbQdgtYrUQLs8Ei@lists.infradead.org
X-Gm-Message-State: APuU4Z90Y2AMhL+jJ8Cx6lArAyaM7nbTwKmsLYMiq7jwGUYV0eyT7aHD
	Lz5N2SoHhDy3I14C2HO58EzN2EmRi3fCKelB3vPjkp5/FmY7qMPiaKYQutTkqQSrdbA=
X-Gm-Gg: AZFdTZcthikBhZpGQMS6hDhQoSalvF6M9NE5HU4Aa1H3UREWYdKm4zNvB02oc460pmU
	x89B8Na2TlwEwSXYmHODrz5d9ZrW6dM0Jq38Xkn6f/74HrPAogp46YCjvFeRQMDhkxGpYOAPOun
	qm7xaGmP6mmm3T2l9WFVTxrI9XcpmZrPVs9tHyaHDL6BtN9uLW70e0jgqtnh/2XZpYGzJVIYABC
	ybC/uTzDlNs+4/7aLrybiTW8f2syPss4UrjxpXNYa9Yq+BDEe0BErcvnK53gLx0YnqO5V4EMn2J
	1jAejnovDif8ma3q3lT2d5Rym8MHFmvG71Ty7PgI2pvaLgBVNgIRHChjifhA6VXLSWgHvZg7c2v
	YCkrxV8Ct0ug4JrPVmVJauqA1DN9nRvi+oN9eQd5sZli0HihoQxRjTVgz7IkiB8LfJluSaAU7A9
	MIXXvdYidjra96Td48JppXIp8fNzsQqjYDMDhX9668QWumKuVfZn0gKkG4RzMx0SDQrDD1pN3Br
	hZWZCWUH6Y6f1SkXKoIHRqh8Es1F3mj4f+OTJi4OTUij6cOvT+sQuh/sBMwW2M43fSw3YaID9nq
	iceQxAX2WfOVPUXHBy9w7MbBdnELlXNx8lNWNbUBQ294EXCj3n8=
X-Received: by 2002:a05:6000:3102:b0:4a8:9836:90c3 with SMTP id ffacd0b85a97d-4abaf7401f2mr66673713f8f.16.1796075928694;
        Mon, 30 Nov 2026 13:58:48 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:48 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/8] drm/meson: add a second RGB plane on G12A
Date: Mon, 30 Nov 2026 22:57:49 +0100
Message-Id: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAF7xDWsC/yWM0QqDMAxFf0XyvICJMmS/MvaQ1kw7sB2NjoH47
 7bb47ncc3YwzUENbs0OWT/BQooF6NKAnyVOimEsDNzylYh7XNRSxIlYMNnIyL2jQTpPrR+gWO+
 sz/D9Fe+PP9vmXurXmqkPJ6boskQ/12kRWzXDcZyJUGqGjAAAAA==
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1737;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=0MnE3ZbnQeRY5vnSwSMnm8Ym9C5CWNC9A6n0zWHBWq8=;
 b=0Gc/oQoLnX42zM7vbVlyDETQOaMyI5Ne3D3zWndYqbYUd8PhtlR47UEvxvvUxQg8C5mdkcNWc
 nPiEeKm/LWED2Zho9SRSk40iERjCaGCsJiDgGEQTn9Z8Hzg/2joepp/
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135851_375795_9870F312 
X-CRM114-Status: UNSURE (   7.21  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
G12B and SM1.

OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
Scaling, AFBC and interlaced output are not supported.

Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
and devices-only suspend/resume also pass.

Based on v7.4-rc4. Built for arm64 with Clang and W=1.

---
Guillaume La Roque (8):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c      | 132 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c       |  25 +-
 drivers/gpu/drm/meson/meson_drv.h       |  44 ++--
 drivers/gpu/drm/meson/meson_osd_afbcd.c |  36 +--
 drivers/gpu/drm/meson/meson_plane.c     | 409 ++++++++++++++++++++------------
 drivers/gpu/drm/meson/meson_plane.h     |   2 +-
 drivers/gpu/drm/meson/meson_registers.h |   5 +
 drivers/gpu/drm/meson/meson_viu.c       |  52 ++--
 8 files changed, 467 insertions(+), 238 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
