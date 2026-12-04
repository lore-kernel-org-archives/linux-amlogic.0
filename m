Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B60B3606A32F
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:11:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YEQAIXhJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=g+YM0naa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6lZfhBNmrZ/4fU58XiIsAp+90pCmMjITeZh1e/6H3Kc=; b=YEQAIXhJ0QLCDe5si8JwirdwQH
	pAio2gtn4ExX7DZFyBTrz0v7UViOaBz9uZR7IvfGIejVajjOF17hNsBZnly7XYPe++t5XVBcGdsBb
	b0KjBPoDqs74bEeD5APXcSJ29xoY7knlx+eoIN/vaXT0Hvv1qZirAeQnEcYJ+TQkcJzKuouSBco/E
	nxJ0ITztt7XW1r3G19p3MR9EMxeC14hktxhrm4y5QYw3aEkJYeT16QrE/5E8bJZu87Ka0h9mhbxVt
	Ftibzy4q+Y2CGzmz3NQpJ2yhsFY29afs7su79zGPDDvDCvq/o+//yMfnsFYXTX0b3QRD2wZMaZlZ2
	80io79dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOO5-0000000H3N3-1OJ1;
	Fri, 04 Dec 2026 08:11:26 +0000
Received: from mail-ed1-f42.google.com ([209.85.208.42])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZONo-0000000H39W-3qT5
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:11:12 +0000
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b894d9a075so610129a12.2
        for <linux-amlogic@lists.infradead.org>; Fri, 04 Dec 2026 00:11:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796371866; x=1796976666; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=g+YM0naaVgNxPZKmcl2K0LQNDAkH3kirv+toifCDZ9gF5ev9yewkHb4GzWO81l3XKx
         tdspfiStBppTYQQcLUHj99cKX6YsVV6EGV0Uzga0iJdM3aMjqfigI27HCykIZ5jMAGit
         UqZNJyGJdegYn2rzQdgvah9qkz7oWvbystZEhsF2hByQVl4xscqUgRjGLTvSxUqnfdwH
         oLMLJX+ix7mDS5GjaX/i6R28TLkwKxQFDl9DVLGiSyC042vlO5Ba5lqjLOwAhZR2u9L+
         ECQsHnd0zhBwTGOmHbFptO2GBC7HZbOIbDzztjqrIr6DVjGmqJBfYoBH15IB42DLKaAS
         mX0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796371866; x=1796976666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW5re7TR6sLcPRoWGmQuJn+quJoeQNNPbtVzCZMbwTY=;
        b=zW23lpBNoXT5u8yJqzyJ4xAPhCeAuABwdi1rgj8OrSOXuVB0KX8rYokb3Ahb/atVTR
         atzsKVv6z75vqNFRdhJAEh6lS3JsUeYP5zkXV3Guy0/nyJl1bSkTnSEtx9H2//5D9rHx
         eQjI/oJqo+YczvKSeQcJihB6Rpgc1ndFPGq5A1wy2VAwtH9bqO+TzeYJ97gdzUz45Ma8
         rWmqVwRGoHPWscfNlSdwpVBMfosELOSoehslDUYMHWbyZvQ4cUyfm+KW9+7P0Asf11ZS
         JNFtN7bqdkSO0GCj31sLnl/tZurDg0P0WTbEE/MA/BHtdVNoV2tJCAu+zUV0bjpIL6oo
         vvlQ==
X-Forwarded-Encrypted: i=1; AL+hErEmIGJzWv7OUnPk5WAotRCEh0nQ/BaNdMbZ0YMeg9nihGMp0K5IIvqejVEnzJYGkS9AAdNuqiSA9k3gGtJE@lists.infradead.org
X-Gm-Message-State: APuU4Z8f3gaTDMgex7MpEoP+OQ/aJJV4+Jin8RKeTBKHHzYFEpTIfooS
	M9dQttsmrgqwChGZg7Hn2LmhutiFC3mhw6Kl2RJIIFIZ4Ykw+xNM40NEyEl1VeEygaM=
X-Gm-Gg: AZFdTZc3QjDVlS0+e0iA4ATpV3+V23yf9m3MduepEw02eTLa3B5aroI3mufVi/pBDhJ
	GPVXU6QVsOsV8BObAEwmE5XN2l69l3hdHH2+gdiOHprJoSPQDDxfLk3jmX1G8YXm5Ai5BmJTY+T
	HBgMbadbU4Cq4XO7rs2LcbXFDmqArK4vi09EWSSpGd9hW6wzD4ntpN1RrNwJoLMqrm20usp1XFz
	lmoEUpr2M0GupDcHhHPIjzdcmKn7HWaPHz3pQJ1vQ0oys4sonjcr9ehE6mhXUgW6XdCr3BCR6ZL
	XmfmhS8+h4tNwAk46cb9Zdd1v9MmKNdfHUS8+UyfkVVL0U7pt+aFyXLoPGeKEs0gRZgMilSZuJS
	3AfUwmgsBGkrD1R1NHvlBGCldUx7kmCpdkBTvDS7JcR4dS2jY8K/z4v2O6zRPF9fkGJQTXvBsGx
	pFd9F0h9/WfPTPHemotdZZHSTtcDIRG9c6qG9QK0jQtE/DRP+T5k6owf+hFFqkDGevuzSFM44YO
	ey9lKEP6oPHZHrq8evchVqf3r6yTKeGU7MA74MIKu5PxZLpQ5RDc/R5TiQu9oRzzWQIVFPkWp6t
	kBvk2qPO+JMMSLcvBiXlM0p9kgKaW2FhHNLf4EROfA55iaW82ik=
X-Received: by 2002:a05:6402:eaa:b0:6ba:9b13:1726 with SMTP id 4fb4d7f45d1cf-6bcc164155fmr732145a12.16.1796371865661;
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17445284esm4107729f8f.44.2026.12.04.00.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:11:05 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Fri, 04 Dec 2026 09:08:06 +0100
Subject: [PATCH v4 5/9] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-meson-g12a-osd2-v4-5-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
In-Reply-To: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796371859; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=21NZInHuXqWsn/Rvw0qxha9Q2FarZ7bKoTIV30vMhHg=;
 b=1Dj2uQeg0DyXJJelppJpzAHyWd7ZTY8tK5aeVGJ8a4GSGpc7K7Whpk5lgcilZ947DvH2gjpdD
 vzI7tkjL5pYDBFvq4vJEhlDXpzom/h4dsm20sxUCTg/JRI/UnRklfzZ
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_001109_389687_F7A15E0C 
X-CRM114-Status: UNSURE (   9.58  )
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 06b326bfd007..466be9b2d169 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -588,7 +588,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
