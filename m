Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF348606A322
	for <linux-amlogic@archiver.kernel.org>; Sat,  5 Dec 2026 02:18:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MSn49fzy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=bF5HBpR7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=7y9YY1TY9D5pSN8AEjFfJsOLw3tpioAXXPSjkQyXJ1U=; b=MSn49fzyC0FctG1Et0G05sqHEE
	BG16PNrJRkKgcCx/Njw3bgrmoQcYzz0ANbBfNkdFLo/Cgx2286kKsPzGPed53Vgkf2PPyBHFIX3SN
	e0DVOipqQrtsR6B9cRhusP1EisKKoUfCFxJ0LT5hsYUX9Cd4VpPc6n2Uw/OtCjdip8ln3UdQ94A0N
	8+/nr/dRy27b6+0ZJj7ln4hsisbcEXVlnkHELJ9rRH7689HG0zuXrOEKsr0r+P+k/ghb8ph20G1kl
	71wiELF/PkjYdrhR/U+jN2+fumnTJjOo2+hOHIk2LLe6aXUfgp6ps0v+r0eVmgE5ECfOZDMgl8Xul
	V1N7ZOTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfMK-00000001thz-3EZy;
	Sat, 05 Dec 2026 02:18:47 +0000
Received: from m16.mail.163.com ([117.135.210.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZfMA-00000001thW-08hx
	for linux-amlogic@lists.infradead.org;
	Sat, 05 Dec 2026 02:18:39 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=+O
	A6Ip4EwTISE1SDyyTN/hOWEgLsmTySAZT+yeMDTL8=; b=bF5HBpR7lNhWlN1Rli
	5vCv1q76lciC4vGWFquiRPxd7SFl7MyY2oHI9E5ed9UrSGGxj09eaDojOOLYnLyQ
	YlD+fsFY2ONz4svT3XDj8HKRCyXb9MnWa5vHkyURBO11e91BmcHmwImhGMmAI+L1
	Zqo6jzCsOc5s5YWFoyBPHjWSw=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBHbXlSdBNrlZzCIw--.43013S2;
	Sat, 05 Dec 2026 10:17:55 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-amlogic@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] drm/meson: skip invisible planes in atomic_update
Date: Sat,  5 Dec 2026 10:17:54 +0800
Message-ID: <20261205021754.64-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PCgvCgBHbXlSdBNrlZzCIw--.43013S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyUZF4kXF1Uuw4kJr13urg_yoW8XF1xpr
	4DAay2vrsYvF1Dt3srZa1xAayfWa1fWay2grWDtwsYvrnxKF47ArW3K3yfWrWUJrW8C3WS
	vF9akryDCr4xAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pM5l1UUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RTREGsTdFStngAA3T
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_181834_799303_AEB306E8 
X-CRM114-Status: UNSURE (   7.38  )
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

without checking new_state->visible.  When userspace submits a zero
destination size through the atomic ioctl,
drm_atomic_helper_check_plane_state() marks the plane invisible but
drm_atomic_helper_commit_planes() still calls ->atomic_update() for a
plane that keeps its CRTC, so dst_w/dst_h can be 0 and the divisions
above raise a divide error.

Return early for an invisible plane.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b8..5eeee77 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -152,6 +152,15 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	int vf_bank_len;
 	u8 canvas_id_osd1;
 
+	/*
+	 * A zero destination size makes the plane invisible, but
+	 * drm_atomic_helper_commit_planes() still calls ->atomic_update() for
+	 * planes that keep their CRTC.  The scaler factor computation below
+	 * divides by dst_w/dst_h, so bail out for an invisible plane.
+	 */
+	if (!new_state->visible)
+		return;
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
