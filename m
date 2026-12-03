Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74D860A260F
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 19:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=emXnjaBq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IujVlVh2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Kd/sAILmxPfSEjVYpvnvm1ibSZhwzVoBdxiPjXRqJ5k=; b=emXnjaBqCP2dBhe0yv7eTUVHno
	R5Y9ACyAFUk6I78azNEtA1SYxYmgSe43wHyIaBWHDUHurUT4Y+4wyZ33uVT+5/dHzdwGijdVeFFuD
	KcC4CtSbza3SO79MmWsVpekyw+ubX8KQzjUqjdG+eGc+gWkOE0vSmv4BOw4UB7d+5c6F7kNv95ccA
	VOBtWPgbtIP09vKcl9o6BAkWo8UWISRIhWP1LX0BrZCpZk5jR6sg4+txQe9MG20FmTU4JhTe75F7O
	2f3O0qYfmPT6x42x5HN48s056jPg9bqa3Lo8OhXQWQ4Ja21YkHjD3t6MkSBjM+ISdVF3lMTTK9yPI
	NW73VNig==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCwx-0000000FsSy-0CTM;
	Thu, 03 Dec 2026 19:58:39 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCws-0000000FsQ9-1Kwy
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 19:58:37 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso1631625e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 11:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796327912; x=1796932712; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
        b=IujVlVh2CvBOSWd1J62nEKEGYQkFAmD1F4kIrd01QWZdH4V0If8dxfidtbtNly/lOy
         Y2BAxvbr/oVangQcvJ0GVCQwklDGxwE111IvM3qcbZ7+iLRvYMJtG1050pec/IYt+nq0
         s0tYVkeH6+5F22d/TrE1SSA/O5KgHLZbrLysnN3A1LCgoCSB81uo7kRDCgipGmE+tm/p
         xoYxoy3Lvj490M9ZH4Hh46RkqzCjJYitpuapmlJwGL7wA1dHve+/tpurrc6lnsCyyS2R
         5r2+w4ZW+LT6BTdlbtGAhIjqubFLNMdrsTs65X/UJdlMn6fmsB22FKzxIvn8rhOQYzMp
         Gzbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796327912; x=1796932712;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2GHE0AUfAZy2JGBtSB+K/ZhkbfL/jLgd7W2/enHMId0=;
        b=jsfCdwc9uMycNFTQ8/V1Vg42Vd6DtV3QBMVZROHFc5VJi2UfqY37VF7c+Q2AGvQlZY
         M+E38iBmc8HfnEQlDV1WmJ+EXumDOVvfPhmAPQ0vNtijn2PKQCkYekxyFPZNemYWk/9K
         YEhMFwoxvbkvVdoIu8K5wjfdvMLITmJX7e+s9WFOQiGGCz777VTiuFSpSYm23KAa6A0D
         HiZoYPkWeQTKpHOAAbNTFUagdMxCZV9OZZelF61qvzYRP/sbbX56w9qagXdTc2E0zZ/p
         KbsJmYkCU7ElJVXWRQxAw68BQhuKd44XXAsQoC0n8A0yDOCyTEjmDQRSu//Jd1hI1DBU
         TgxA==
X-Forwarded-Encrypted: i=1; AL+hErGg6bs2I4NXAE1B4fEBxO/UWW7CLe2kFVgmDY3DZqOFR3x6LsvJ2ohFFTR+vJkyKo5qHAzLrEuOHpzlmwDK@lists.infradead.org
X-Gm-Message-State: APuU4Z+n/puo++6XnkoZxDicQlLm78UA4mK/5EV1EC/Rmh5YZoKW2qsw
	Lg3sY+eD6YTTrUmMJp5jjVvLOhaJrrpaEQB7qO6Ei0yq17vxv6FtEfPSo+jgPNOxCD0=
X-Gm-Gg: AZFdTZfuOejYOO45p3XV/BTqWOkcITUt4jklvoZG6A9e6Dx6UAoQdF+DR52eMCGQuZF
	sCZhhzo8Qr2duNARsNQvW3R/I1+WE7w/mX17bhLXi5NqtGk0fzTtvmAVnlYhNw0AecQX7JsI5Rw
	KJZhQwoUhsSjZAgvccjmNEyIT4+qyCMTUsJivZmJ/e0vW5iukS0YykGOlWkYY5t3kVNbciPNkZv
	85X7RMhqhGJFcCSRaaqVEmTOXDJGx1KYvs+VaC0JeeeWjuJRwlHnii+X9skr0ZJGlMnfghoSyfi
	9i+AAvP0dkEDqVyyu7muCy5hK9xly/xQUhr1WyxGqfYczbpbxzUPDGFiLVNeTMqFuwoA4dnMQri
	+WSpyl5NK0KDm4kbQT1fbAEAaeNB7hmKtzKl9HSg28YQKQmOcIjr5csi5CaqC4S/9GPpX+Oeyx1
	CxeQ9jYTSfx1ARrIlKp0+5pVaf5LZwZVNLNXraqEVRHfqFFYRbeg4lRTl7o9CwBpq8eYJEbEgtq
	cC8dlgZuJyeFHXQx0sXBHIlQ4gJj73UtJy+7x1flwV26kj8Xnimw4BknMdpbeRkoC8xSZgncavC
	t62WjBb+a8sqlfKKPnzke2+j2y91qWqml35/fSm+DyW9H49Lrlo=
X-Received: by 2002:a05:600c:5306:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bb887c994cmr829703345e9.2.1796327912566;
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:58:32 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH v3 0/9] drm/meson: add a second RGB plane on G12A
Date: Thu, 03 Dec 2026 20:55:48 +0100
Message-Id: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAE3JEWsC/2WO0W7CMAxFfwXlGQ/H6Ua3p/3HtAcn9WgQTaa4q
 0Co/76GgSbBm69179E5G5USRc3b6myKTFFjTktw65UJPaedQOyWbAjpxVpqYBDNCXaWGLJ2BNR
 427ILFkNrltV3ka94vBA/Pv+y/vi9hLFiasOzCvjCKfT11ZUBhqhhczsgyXGsxT7qmMvp4jbZC
 rxqOHzQmCwgML+25BADobx7Ph2iL/IU8mCqyUT/CEL3iKAF0XLDz9vOkRDeIeZ5/gWl7/Q8LwE
 AAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=2744;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=uLZNhfk0AeAcLfj+jfqDFd4DpRz9n3+p+CGe9kgpOPA=;
 b=9chJ+aVnHVJ/7ToJUYpn7naBpK37LWFfBAeWHJCxX550+HZOIHr1wwwVyk9b7AzgFyh9fY1oF
 JG/UaELQJW9CAt2+jFfj4tCbIBJHS64tf47fy2zdMvQcO/wMkym7ocP
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_115834_426983_C4FA7958 
X-CRM114-Status: UNSURE (   9.44  )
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
      drm/meson: clear pending primary updates while disabled
      drm/meson: add a linear RGB overlay on G12A OSD2

 drivers/gpu/drm/meson/meson_crtc.c        | 143 ++++++++---
 drivers/gpu/drm/meson/meson_drv.c         |  25 +-
 drivers/gpu/drm/meson/meson_drv.h         |  45 ++--
 drivers/gpu/drm/meson/meson_encoder_dsi.c |   2 +
 drivers/gpu/drm/meson/meson_osd_afbcd.c   |  36 +--
 drivers/gpu/drm/meson/meson_plane.c       | 397 +++++++++++++++++++-----------
 drivers/gpu/drm/meson/meson_plane.h       |   2 +-
 drivers/gpu/drm/meson/meson_registers.h   |   5 +
 drivers/gpu/drm/meson/meson_viu.c         |  52 ++--
 9 files changed, 472 insertions(+), 235 deletions(-)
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
