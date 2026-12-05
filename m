Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90166606A32F
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 02:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ij+JdPd7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U/Roslkk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LgOF0euEGg/FCYJn3LIMhJU4zngkmA6Zep8ljDkQ0qQ=; b=ij+JdPd75f76X3UNonqEiYzK6S
	MMYZ/xi03GjFSkG85I7584KXpW/U6v8xi2wSQ7uRzwjyuCKBenNpeQLtV8XyDbOaps5VcPukPh0x0
	KIsJv5xii0adUzT1IHxh3z8cjUd1Ia4R3VLugbAcv7Ht9qxaBcHMIGeBEWGNxIRIV442/Wq7+72IE
	6Ek9Swijl11K4nPNmrzweYYX4PuJaBkeQxOWOEQB9tBPhbk8wEeWcPZ5arYBohPnDXJCZowavSKzl
	7lvwPxWGd+5/EKOJKoKFu79QNhy+VsU5Wbmq89p3z6NhncbDcMCUxnW3EGsO7O18Mc+H7xDMUjB3a
	D+AvnruQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfjV-00000001uqQ-3ATK;
	Sat, 05 Dec 2026 02:42:41 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfit-00000001uoW-1JaW
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 02:42:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=A1
	caN+klDcksJj5LmgLHI0O2pCNZFdxMkdtbhZuaLvo=; b=U/RoslkkbY+JPidYDy
	mV3XPri+YsjkenwkoS/H7lBIr7do7QTyE7Qsbv80iTR3xE88vTqXp3B0UkRsVBxV
	EFM6QpHgPUUTzCLMqEMgDew9l0tl8YTiX0tR/KWemDb+Pupfb+m1a54OyNlJeDmD
	6rzqVEZkq2kDYpUdjYygdF5NU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3P4DUeRNrQeGuMg--.25495S2;
	Sat, 05 Dec 2026 10:41:25 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] drm/meson: disable OSD1 for invisible planes in atomic_update
Date: Sat,  5 Dec 2026 10:41:23 +0800
Message-ID: <20261205024123.19-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205021754.64-1-shxzhaosr@163.com>
References: <20261205021754.64-1-shxzhaosr@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wD3P4DUeRNrQeGuMg--.25495S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyUXrW3ZFW8tw1xtr1UKFg_yoW8tF1UpF
	W7Ga15Kr4kZF1Ut3srAw4fAay3uan3Kay7KrWkKw1F9r1agF47ZayfK3yfWr4UJrWrG3WS
	yFsakFWDCr4xArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pNYLyNUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RUzcWsTedWUDwAA31
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_184210_871238_87275DA3 
X-CRM114-Status: GOOD (  10.21  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_plane_atomic_update() computes the scaler phase steps as

	hf_phase_step = ((src_w << 18) / dst_w) << 6;
	vf_phase_step = (src_h << 20) / dst_h;

using the plane destination size.  When a plane becomes invisible (for
example a zero destination size submitted through the atomic ioctl),
drm_atomic_helper_commit_planes() does not call ->atomic_disable() for a
plane that keeps its CRTC; it calls ->atomic_update() instead, so dst_w or
dst_h can be 0 and the divisions raise a divide error.

Handling only the division is not enough: returning early would leave OSD1
enabled and still scanning out the previous buffer's DMA address, so a
commit that replaced the framebuffer and freed the old GEM buffer would
become a DMA use-after-free.  Call meson_plane_atomic_disable(), which
clears priv->viu.osd1_enabled and disables OSD1, and return.

Fixes: 7db647aa8b13 ("drm/meson: Add primary plane scaling")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b8..f836c8f 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -131,6 +131,9 @@ static u32 meson_g12a_afbcd_line_stride(struct meson_drm *priv)
 	return ((line_stride + 1) >> 1) << 1;
 }
 
+static void meson_plane_atomic_disable(struct drm_plane *plane,
+				       struct drm_atomic_commit *state);
+
 static void meson_plane_atomic_update(struct drm_plane *plane,
 				      struct drm_atomic_commit *state)
 {
@@ -152,6 +155,17 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	int vf_bank_len;
 	u8 canvas_id_osd1;
 
+	/*
+	 * A zero destination size makes the plane invisible and
+	 * drm_atomic_helper_commit_planes() still calls ->atomic_update() for a
+	 * plane that keeps its CRTC.  Disable OSD1 instead of dividing by a zero
+	 * dst_w/dst_h below, and to avoid leaving it scanning out a stale buffer.
+	 */
+	if (!new_state->visible) {
+		meson_plane_atomic_disable(plane, state);
+		return;
+	}
+
 	/*
 	 * Update Coordinates
 	 * Update Formats
-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
