Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F6F4606A69E
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u160k3EN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=l4MDBptN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jiSUA09Ql5IL/Nt6GdlZbC62iITTcBgQc09kDGrwDM0=; b=u160k3ENGdZueP5mi0iiwM86/N
	TIf64yfKthGmoxQAoflv0buifg65MHFu2yQxZFH+J4fVZY0L+8pf0MS9WyITcAKqry7W1bG2NKBEq
	EOKgFESf0jDRoFy1VPGpVgbKykhPs3rXmnjTjAecEMC3TbAw2KAgyE1y1bs9YIQJeGjWc7bMoiqn2
	qdvBnUjnnGYJ1JtwzcXvEmJDeEQ40utNdu7Z77vQxXm7Bk0bW2iTKnTAcSrWnW3VPE6QFXk0efiR7
	sLPgN7lTsWHhgKhegVtSuX5nM/A2Hn5nt4O3s40WAiiQFyDR2Juqx8NyaBRYSoIpHHzvg7jQlsP2Q
	sQyG0sEA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNa-0000000FlUo-2dGG;
	Thu, 03 Dec 2026 19:22:06 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCNX-0000000FlSJ-2wQb
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:22:05 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso970715e9.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796325721; x=1796930521; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
        b=l4MDBptNyfwR6OjzYoxGeshgw2L7+BqBOf/naT8x4e/88YT/170XUWQwh2Pph3BDWs
         Hc8p9zJvQrwJot6h2nH9APV0yn9JTZM02ZCgG583KuHQ9c3q9/Yv+sOgCPcl7dNHzQdv
         sVnSulpUPfJ6eFcDE6E4Ucx32xNJsGVUw5jU1Y7Y5NTbLZAwHTwCT0NtVNhc18NSVYdB
         ERKLypoLFz3CicHa7uTy1JZPlKB5pzAY7+ehg5EZe++Fi3s72enet1HLeUJG7Qj4odSE
         89jny1158iAujJS+27phTlgWun6GN4p+NASVLaKK2eceDsEqRemev4rUaD0zW52gdHXM
         WWTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796325721; x=1796930521;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tviJMIf6jx33TFHe8CwT42aGk+CyQV8dkgPLqs5qtc0=;
        b=wErMsU5GcGE06/NZQW7zYMJs9EyknSwgJrthb/w75aDlXisFsHqAUniLuK7G3Llqeq
         On/hGqrxE1eSoPKU40TANVCDoxZ6tPTjPfpuqlQ3VRpfDiLzeDoV9yIxPuxGpPd0OkIn
         LNjkoM1puqJ/8p+TUjS0GX7EN36L4iYwIG8M0XPfxNs69SlelACv0OduB5256cdSaLZt
         LbZWI7IbU6eXjU1d6fpT3i2N7xXmtXuR+0tS7d0K8N5d6ftgC8M539QxFkyBBjfUkJJ7
         IDxOPGKyXQTE9ELhCebhxelcCmmp6bYCsAG0t5Msq/P6OgLMmPf9+2uRTBp/B9LvLRsK
         yZ1Q==
X-Forwarded-Encrypted: i=1; AL+hErHhgLTbafNvGfNfaawdYTOQYD41fp9NAx5gC0t5sa/zdfaDwrm225Jr9mXsw9pf+4TYtHHf8HrMD10HPpGk@lists.infradead.org
X-Gm-Message-State: APuU4Z/gQeswG4NM6DmduigrbAbLZqmfJixcv0T1IBlQGzD1ggUeUG4j
	AxTk5O0RwZ7VWw0c1Bud1tSgqsOZXQLORiDeI9ryQHMX1vHWg4Vs6CIWF9BV5naopvs=
X-Gm-Gg: AZFdTZdCjLmncbAUAiRzdvbczpmaeA2HfZ72kZBCD18rj+byjtnWdsoeGb6bEubLFzK
	hjmnmRxnzQN0XbrQgeJdn7Fi6sZFykPKOqzdNLfq7Z6umFHM1zbbfdIAow4paTG01V+FcPMS6xz
	jXg0y4dadDtf+LvvP9DHJPimlisiP5eD1c6NRPWHUXDpUQ40kt9od5zxHT/6sAOYVBkb8EJBvQZ
	+yXi59bZCEEh2MuSjIgGgAKi7baPshwUyFMnjsfyz4ksWRwnn+cfJv1i7O9HkSKyEi4MGwBslze
	HmQKsG/JZWkkNvgXhsvJeiIiG67L5YPWiy7ZIQ0w1PDXxbG9PBZTf9fpA41Gja7Hr5w3eSyZ0Mu
	SiSvhB/0tBi6VR56bOpHSOF84pCwiWRxJtYkkGnm8kBDHqLbqW3xp8nRD+MtagmF4YiTiA1PxGs
	WROsvvC00SgTTOg8XLkNPtUHVmoqEesAvBED208Ozx+yB+OC2uE2holU3xc0lnrB4T15c9z2gTZ
	OECtjmkfv94QZ9TcU5TI3hx1w0SwRx/EICKMLHwSPQtLPlLoqvEJXAtwzSucGVMS5TzhQQUvbaE
	aELDWi7JQxeJytgE0H3CHNxBM76K1Ac0QtiKEGzBxkoJL4UBbT0=
X-Received: by 2002:a05:600c:3493:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbe1f02166mr53100075e9.4.1796325721289;
        Thu, 03 Dec 2026 11:22:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm878935f8f.19.2026.12.03.11.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:22:00 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:21:46 +0100
Message-Id: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAErBEWsC/2WOwQ6CMAyGX8XsbM1WiEFPvofh0I0KM7KZFYmE8
 O4y9Obxa/9+f2clnDyLOu9mlXj04mNYAfc75ToKLYNvVlao8WgMltCzxACtQYIoDQKW1lRUOKN
 dpdarZ+Kbf2/Ga/1ledk7uyFrcsKSMNhEwXV51JMMnPKi8zLENG2/jCYLfrWF/qsdDWggOlVYa
 O1Q88XS9PA28cHFXtXLsnwAJ7RNotwAAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796325720; l=2577;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=FHS1Oc8llEYWb3F2WRbQRiWbx30pamY4s/AfEwOD9y4=;
 b=dcK2M3GrFwnwzWbFpOaKBR6dlO5+E3Hl3fppMfrMiNokpdpwHUwwfQqN7TYLJVRN6RP1m0KrQ
 PoATBikbKOsCdMhqBHkFyhgiObTFTVYMAIEUtkLpbl9I7gKe9jcDVmG
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_112203_761809_253EBFFC 
X-CRM114-Status: UNSURE (   9.12  )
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
and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
(1000,600) was checked against a border drawn by the primary plane.

Runtime testing is limited to VIM3 (G12B); G12A and SM1 are untested.

Based on v7.4-rc4. Built for arm64 with Clang and W=1.

---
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
      drm/meson: clear pending primary updates while disabled
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 +++-
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 409 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 481 insertions(+), 238 deletions(-)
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
