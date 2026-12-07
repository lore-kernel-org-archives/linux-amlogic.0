Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5674E606D6FA
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FkAnz75P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=irUbielX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=2aX7xpf5753HzR7NmvbepBbNbIA/hpppqYLJr4DkpLY=; b=FkAnz75P2MZu22Df3xeeS9wvgU
	nrA1oMaDU+5IWnyZ1UsFf+8VqL1yO3y7kqX/h2nBEn0kHnws5QbRx1W6mSavJwRZxFWzzFasYVGp2
	SO5Hm+WK/nYCB8cgNFqTLehodUxwUtxFVVmH3Yy9xL/+HRvK+jeN/FEFa3JcZ0tZ3J5yu/uE59dqh
	axE4p7yb9JnA9cMqpbys0J7plmsQg/aEPLrdSROz9+xY1Y30obI4/dpQ3un3cP6lXN8b8grlSnAU8
	0oL3Bn+SkjvR2QzygNptO5ZZd098Gy1J4uhj5JLNRRhYTqn6FUlDObQthrJKlD2R7usztWauT0cXG
	T0RMI6hA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJs-00000006Om7-0F84;
	Mon, 07 Dec 2026 16:12:04 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJb-00000006OFw-1kVY
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:58 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so29733375e9.2
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659905; x=1797264705; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=irUbielXhVQhHCPpe3AEDKRByKCD/IRB32HDbtnMNfrmzoDLGJt9YJ9XD+3VpfSi3U
         uf/sVxct2/W6lthtSKYd+/FL3nolHMaBNGPQdaQSznNxOqEKN27vsoidX1tfbUWCOpsM
         qLriUoDRnQjKT2i8C078tYJ/uwidQZomTTWZfzudelps/+m8A0C27+fXKYTc/OTXX1iG
         7N1pFoneBKQamNcH21nkAvG6+4+FE9x71EyDKpkvFEnl7GmzvPOQgc+kAehM6NuRO5d5
         s4o3bpZw5WmXnH9v7lO7+wr5ojk5b2iiYl/NjrxuxnRalo/jmUaWmmCqteOIyJ9qHcAx
         kLeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659905; x=1797264705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0f80v41kGzDz6ww3dhajhC9FIw7j9bxuFg69AGSDJFY=;
        b=Rc9i/v9WWU+yRw0qjEXE3CSVopWw+i4zQsJ0n2JRGmLdSrguo4Yl+NhS6hoxLyupW+
         Ni3rqjz+r8GdA9wQlV6IFwOKhsOV+OXj85RolkGp720A/ZxdQmjKnOCAiSsccrXufEd8
         3x58wSYB9IeCs2+4mzklxgGVUIm3F91t1PwUtJM+KrUW58DpKLh8C4yGyHDIUbrJsjMr
         2fae5b3Ignj0rJlsxFWNHE5+La9+Dh52PwqWrJCS/G++DMZza+pSxrvuCQtKaGC6pUfy
         Q7rd35Os/2FMZy41p7oB25ZRFtCkydsEwWZ2KN2KYCr8i4pjSxdObVCnwWiJ4KBVMLo+
         DTuw==
X-Forwarded-Encrypted: i=1; AL+hErEEwZ5hZSdw1AgIpx1RliLl8gxE9ln1uX+xB/+N2NepbPmG/61UD8xEfu3yJ/GcOSvNz1a/Uli+Yu6sDV8q@lists.infradead.org
X-Gm-Message-State: APuU4Z8Tzyhe2PIW1exVLrzi0wuHfJSPuLG4tqiI84gtrpOdKI1DQE0L
	lzrv9UgNfGAXyqR86lz6OjM55Z13DoJRuRTbfYH3ruseSGeAGWd9SJsIGvVutwTUJEY=
X-Gm-Gg: AZFdTZfteHUYHFPDznY9Lq21jJvqlWqD5DG5/yrcfusYnHih/SIGMBm/X5SxzdUdf8L
	XmvbD403/W5Y2p6Eckd4Wdp8zM3kZk2wDnrW41elBwJldpOzmPQlJbUFN9U5IosPC/lxyJhAyjQ
	G6Z7IIOWoAvLFsduphRhAHmLYtw0mQFeBo61X2H2WlzO8kZ+6vDI79AdNWj/ejF8lV0oDBKA3gQ
	BIQ+VMphpz/0DwvtcGigwAftkdPqSacZY9ZORIg4fs6ySfXUzqOoK430n3EoOcxwsbepChWPO+h
	q6S/I/bkHQjGd0DrF/0A6dcBDpgBwBkCqVvViezKviV3vy5HFwi16dUkm9tRM2b3tX/fX93TRDD
	4N/Y/qfF9AlfRjjPx2nxdalJADhflaGFS9m6wNQDXnLdpzyJbOC6Hl6OnVyGBRX3q1O+lHEN8oA
	ESMX/GJ3vc5MsJps/a/oxJQDl0xYAj3Oy+ddkj0yrc9f4E7/AuA+35LLibbUULnR09KcMSrfyYh
	Xhp2uowTaleYgO0lCdA1QDBXzZWSB9YrErgjM+QkAILVEr6xFigXlH8DivXZpV/UYNCKoVv9IGV
	9bxk+7eizQ9NmkmZrt6vAT/0V3DvBSP8/Im6Lo2NlNw2XFFoFHk=
X-Received: by 2002:a05:600c:8b10:b0:4bb:5de1:e92c with SMTP id 5b1f17b1804b1-4bbeb8bf30amr214696205e9.26.1796659904733;
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:44 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v5 00/11] drm/meson: add a second RGB plane on G12A
Date: Mon, 07 Dec 2026 17:10:44 +0100
Message-Id: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAIzaFmsC/4XQ3U4DIRAF4FdpuBaFAXa3XvkejRf8TLsYFxrYk
 jbNvrtQNRq3iXccMnw5w5VkTB4zed5cScLis4+hBvWwIXbU4YDUu5oJMOg4B0knzDHQAwdNY3Z
 AQRo+aGE5swOpr44J9/58E3evnzmfzBvauTFtwuiM1CQd7NiuXJro5LN9+j7QgOe5DY4+zzFdb
 t0Kb+BXDcFWNQqnjGq9HUAwZoHhi9GXd28SPto4kdakwA8BTKwJqMSgpVa9E4DA7hDiH0JUAuy
 +73rYGuXUHUL+Jtb/WWRbxAnVCcmccd0fYlmWD45c7aS1AQAA
X-Change-ID: 20261124-meson-g12a-osd2-24b18a3c10c8
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=4204;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=7/jd2EXE2ZhmYjhtNYxlWoZaXGCzRkgZ2zjJY6ybf/Y=;
 b=4+EqG/kqsPUakWO03/3+8QrcnKT6QcUTOUfLxAtJYdOSf81Ljtjnd1O4mO5yCDYQS2vuAOU/Y
 4kt5EB1rrfUC+ESYufvEXwUzIW8yCLzJwT4Ix2J/VQFeL6dIi+iLOo1
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_081148_809956_6F0E3673 
X-CRM114-Status: GOOD (  11.07  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Based on drm-misc-next at b5a1ab58fb65.
Built for arm64 with Clang and W=1.

---
Changes in v5:
- Sashiko found an early canvas release on unbind (patch 9) and a clipping
  overflow at INT_MIN (patch 10) during local runs.
- Check OSD1 address alignment even when the plane is fully clipped.
- Check the AFBC offset and size at framebuffer creation. Use the
  superblock-aligned height for the G12A decoder.
- Send the flip event after the OSD and VD1 updates. Keep the old
  framebuffer until that flip completes.
- Stop ENCI on CVBS disable.
- Set up the OSD2 canvas before enabling the plane.
- Link to v4: https://patch.msgid.link/20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com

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
Guillaume La Roque (11):
      drm/meson: honor framebuffer offsets for the primary plane
      drm/meson: isolate primary plane scaler setup
      drm/meson: keep RGB scanout state per OSD
      drm/meson: parameterize the G12A OSD color matrix setup
      drm/meson: handle primary plane zpos allocation failure
      drm/meson: select RGB plane registers by OSD index
      drm/meson: serialize OSD state updates with the IRQ
      drm/meson: publish pending plane updates with the flip event
      drm/meson: release canvas slots after stopping scanout
      drm/rect: avoid overflow when clipping distant rectangles
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/drm_gem_framebuffer_helper.c | 116 ++++----
 drivers/gpu/drm/drm_rect.c                   |  19 +-
 drivers/gpu/drm/meson/meson_crtc.c           | 200 +++++++++----
 drivers/gpu/drm/meson/meson_drv.c            | 134 ++++++++-
 drivers/gpu/drm/meson/meson_drv.h            |  46 ++-
 drivers/gpu/drm/meson/meson_encoder_cvbs.c   |   3 +
 drivers/gpu/drm/meson/meson_encoder_dsi.c    |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c      |  36 +--
 drivers/gpu/drm/meson/meson_overlay.c        |   5 +-
 drivers/gpu/drm/meson/meson_plane.c          | 418 +++++++++++++++++----------
 drivers/gpu/drm/meson/meson_plane.h          |   2 +-
 drivers/gpu/drm/meson/meson_registers.h      |   5 +
 drivers/gpu/drm/meson/meson_viu.c            |  57 ++--
 drivers/gpu/drm/meson/meson_vpp.c            |   3 +-
 drivers/gpu/drm/tests/drm_rect_test.c        |  29 ++
 include/drm/drm_gem_framebuffer_helper.h     |   3 +
 16 files changed, 743 insertions(+), 335 deletions(-)
---
base-commit: 215a33db83473a5e9826301b7648084d1568092d
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261124-meson-g12a-osd2-24b18a3c10c8

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
