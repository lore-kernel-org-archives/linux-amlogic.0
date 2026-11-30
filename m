Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1245F606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 21:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sObq24Kv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RY2gj2bl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8hoS06a+NMMxfbN0mAzR0+svl45rLbju9VCkFReRbOU=; b=sObq24KvS5qRbPHhCa/3F35zqa
	FQntr575h0TwK0AFdY/g+plkW3vQZ8DHelRA98PMkt3q+pIwDLn37KMgua5upiUL8ReBPosTZFPM+
	vTwmjLPU43Mv93yfE8Pk29jgVk8kTv0F0cWkVhF+sCEhdqhxrwqXu7X00onc39zkSC7eIojApGI07
	ycxUhFVjpDRBtTaBEt511fEAJVU1QdPVy4IAxSU73NBzQ54SUpIGq/Qnmj/C9geDlIACkCBgatI4t
	zy08PVSIRV8o9dEFQb3ezHPQ6aMMQ3lsUW0rCqN664ADb0rM/OFWGl2wP6FoYXRzRanE43Y4CDuKR
	C981bb4g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Ol-00000005vQP-25xE;
	Mon, 30 Nov 2026 21:58:59 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY9Od-00000005vJz-1iRQ
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 21:58:54 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-491846221ffso9722942f8f.3
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 13:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796075929; x=1796680729; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
        b=RY2gj2blRKGIjcXQeDomWW3tCSKWt3BWnL9f4T6Jdp8Dt4DO//qpCtk6qSMjtEy2Af
         yU6JG3DTBHgHKkIdh6Gg9sPe2DDSrPCuEfHlpU1FygrAkJ1v3h8kUu/vzfd9KFxVnJHU
         Jjaf6XxIDom2O9qrt3/OSsL57vUk7CtPwESRKguW67cOqqXZRVYUFIuY3KTAkMW5oQld
         gFfpamOM1DPY2MEXaq5PZz0CAFiJSw0AYNulB16I+N2CkCe76yDPm8NwWbQoHc/wEz+r
         vu1xOx2goctsGQ+fbxj8zU5cuMfQ3jlmOJp6wTsgb36tDr7k++yCEV241gqy+U843rOi
         3cyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075929; x=1796680729;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R3OoP+waTkPQx/suJFqYjvRuHOqbDc/TjiLT0CoWHk0=;
        b=d1LN9kzLWD1Pn/FSded/6m1pD8q1LGaL0snSitaXFlRvoN8HEqwZEOoEvsBiAjzZVP
         iTudMu5IBjZomyT0b8yHsqD0bOZH01eoD1ij7XMrcVpfW1YP4XOuH+61atAcHAAyJs1G
         vEPrKJ/o9O6XldN7+0NP93E3IvYTIqZon+v8nssh0HMAEpqVSZ7IIkyXZzJqIwkUaMGb
         rsiL5B/lR5aoDA36GipY87+9Vi6mmq+FSkXGn6/34I5lgrn+4LcGodulYqi8ewdgW5qt
         lTRAvbGaVOf86nUWUNWLGNkKl1omx3DdL6Gh5U8VbqP+V5Kp2BPnPlPupZMWYlIEutAd
         2bQA==
X-Forwarded-Encrypted: i=1; AL+hErETNOsOi0vcZCSITPXXJXBK5xzTs+je/jI8eoxMOUSsG4YPq/bKOnrAZtsADFMrrZl9HgsHOvHZgmCxm976@lists.infradead.org
X-Gm-Message-State: APuU4Z/6+jgM6wbM4jYR68Lpiv9FwZulrcU4bV6uwmOwzJEFdpCWHTh9
	YzRwLphq6QLqXUojMVWBpWBxvKP8iYqpUUfcRfyqyN+smJP9s6rPCbcaZYY60AETkSw=
X-Gm-Gg: AZFdTZeEzsmHOTAYlLM05JTeBQGbNUwL0RPTtIgYl9gDdiwFGNIIgSajpjkKdu7igI+
	EdCYqPUrZiEZ4SP1aEjvmcR32MxE9RH3TxRzbAQqa/JkXvtmRWbpS5rcc17yfmjk6LaPj9VpMPa
	Agi0BYYy/H2b4iyCWlPBdSdyjMoeuH7ZQylenIKphBrxnR8yEWw9kF2dh7jqqDgJ0plJruoP38q
	1/A0Q8aZE7TqLUL/zwqI7yLO4PMpCUm0CvXr3GzCdbxdJBCKBdB3uQNH6i8iO/EZqSVD+hSDao6
	lrlPJG6RbPh3q+O4ZVRat/4GVh6JsiAIgNbM1KpODGrn+26RLAfO1Qc2L4vM75Mchd8yRULrjSw
	Prq0gbpuB7KK/eZnPkzRli//BBoz446GyDGmC4MZ9Db3bl5dfO1B4jJ2hz2nEVYw7bEZuUbyibF
	AtgPgbTRJBBLX7fh72OKJJKdWgtxKexjahQsTrEMCFLq+yQCobc4bYcfn/65kTn7X01xoc4lST5
	MM0JStCqWWCtoKZcncEaHWw6GWD/epYUFy2yKglblDh1w1Hf72YDu9EydLLjT7WtMc/MKtC9+Vp
	SNTPgwvmnWvqiAjOPZdXhKiuFwHfGhLLI7g+H+87uQq9ec0TUtg=
X-Received: by 2002:a05:600c:6744:b0:4bb:afae:150d with SMTP id 5b1f17b1804b1-4bbafae24acmr296996085e9.33.1796075929533;
        Mon, 30 Nov 2026 13:58:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm67416090f8f.44.2026.11.30.13.58.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:58:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 30 Nov 2026 22:57:50 +0100
Subject: [PATCH 1/8] drm/meson: honor framebuffer offsets for the primary
 plane
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-meson-g12a-osd2-v1-1-aa982300c20e@baylibre.com>
References: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
In-Reply-To: <20261130-meson-g12a-osd2-v1-0-aa982300c20e@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796075927; l=1022;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=f1tDtREC0kCzfo4uGKAzy4ADx7iIahEw+ui+SHe8KH0=;
 b=03AGAXUbVsOc4L7hSVGccjIqQ9ZNmNyA90H7VKnyszpYiSgD5DUJGRZuRAj5jhCbA2fh5z2pO
 c8Gwznh0WZzBGEcijzo6u72CMqki5ABLLzzJ4hxO8K3u1jDIUCieesn
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_135851_474547_07A9B5E9 
X-CRM114-Status: GOOD (  10.51  )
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The canvas and AFBC decoder use the GEM object address directly. Include
the framebuffer plane offset so scanout starts at the requested buffer
within the object.

Fixes: bbbe775ec5b5 ("drm: Add support for Amlogic Meson Graphic Controller")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 76eb8b80ad8a..639234d2f9d4 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -368,7 +368,7 @@ static void meson_plane_atomic_update(struct drm_plane *plane,
 	/* Update Canvas with buffer address */
 	gem = drm_fb_dma_get_gem_obj(fb, 0);
 
-	priv->viu.osd1_addr = gem->dma_addr;
+	priv->viu.osd1_addr = gem->dma_addr + fb->offsets[0];
 	priv->viu.osd1_stride = fb->pitches[0];
 	priv->viu.osd1_height = fb->height;
 	priv->viu.osd1_width = fb->width;

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
