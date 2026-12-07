Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED20C606CC7F
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 16:12:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xM+ZpMAf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=DqljSCyH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fdLl/JgY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PXfIUoKhre4Pe6vAd0rLzzkh02tn+97YNsNRpN2BykI=; b=xM+ZpMAfQhlnz+dJzDNPkOdgJc
	qv7aJe4beDLtm+Lo+ZBKZpb4K0rZN8pc0++IXNi+4A8+8OShKVxxxK2vhKIJiXLRmJkbQNMnGzbWL
	rCcYfpQ+zpa2b/Jsce/IM/engNHjjq/Ut3Gr/5yf3TbzWUG+D5Rh2P0naWLNQnrOnqW2s+B/zze1H
	1uRQKVnjzzNRAK7MFxucagF/nOYtQfnmi0Bp5xPulhIay1xyRRgcDPgW8d6vjD6ZszGKhu657Rpgt
	8TdzWtLRPMfISTjtotmdcSy+YKco7ZjlV/uSUcrJyNIaaaa8otD2CoMGV8kNf1DEjQSUWGdtwAg7Y
	h8K8RiRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJl-00000006Obj-2onN;
	Mon, 07 Dec 2026 16:11:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJj-00000006OWg-3MxI
	for linux-amlogic@bombadil.infradead.org;
	Mon, 07 Dec 2026 16:11:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=; b=DqljSCyHxfc71L/juAWbG+Cg5S
	9LnE0PCZubaIqPbZlrYNSL845+MABhBtixEUsEamB2FCiGBxTrHpK4h69xQWDVpMdV5Wey4p69BRY
	exlQjsOlFVZakPoN6RqY/tCKi19drwtkAcCsk+7EE/9Q7CzxX/jringQ129pjQysH2XbRF++irY16
	4YBVzjoZEoV6MwCrfbemZrIYeuXENmypOp5fF/4DieOuSG9EPBpLw4nxhZOoBHuijTUpHNHhDGXcZ
	5jC3pusTnuDTroDhVx02pfAzLTIuHJMn1oJkhiFIvdGVjN9YRGL53/ggSYw7eTdBcWVB/80Q6fqfR
	78H0KjfA==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xabJg-0000000GacC-1mi0
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 16:11:54 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a9be758734so2891337f8f.1
        for <linux-amlogic@lists.infradead.org>; Mon, 07 Dec 2026 08:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659909; x=1797264709; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=fdLl/JgYMT56iS3V+x/FpKR1cuXcED78mTRLhwqu0J0aHjYrHYyJdfL3yp+OW9lPmZ
         ogMmGDSPt1bJ9BnEjLYf6NJUhGD+p9LgFZsPwtP11jQEwKobwz1H4+ydc8UUUhL197us
         b3pLMIDXJ34+lrPV+iXa7WmMM4ou72E3xSyYFF8FS/NS+YuNseWcuHR6TKTZGNwbKrhc
         GU5Ahpn4j9OAU54rw18xwAOx4d/G3RNXjqCpYFj5tuS1aDD2a1cQKMQXTTAoe8NPhJox
         hL139/cODo2AeSn7pEOSsH1xmJG9yu5Yqb5gqGYyjp4TdJv75gh98nupHSRK1WK7nv08
         xc3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659909; x=1797264709;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KQODMRJcgReFMpPrc3PPRpDJiwvDSE4KxCxqJhepydA=;
        b=mz0rHmbESu6NJcGGGN5G+/IMD9uJhhtItEUDO7LDPQCMCjCepBv98gCQ1RfuKlTQyU
         3XLlnNosBjane9P15h8OmqybKKA2/Vyc2a68lyjLWI7N1Q4uaikK5BbMe+jUORrbN0e8
         1XqfUA3fH2Aff3nLFtad4VJgTKEdUsTtdVH3NSSnZOdyVSq56WVa1RqhejIbhPGSLXQW
         cQx4qetiSibq7qcInJEMq7y7zGwB7ZzXOW1Exdq2IHMz65uqGf37jb48jB80L9hAasua
         bQZGGhubFZ+0/V2DcfawG/gBp5NeVSQCG8F4Q2/8qvnDS1kT5hH/x53/bB25Bv1zxtW5
         d8ww==
X-Forwarded-Encrypted: i=1; AL+hErGBM0EZh76Pe8VnO96frU0toKN9pdtRVvLCrA75kecgVx6B/Q4s2esKPZikK6JHOGYqcjS1JK68Qy2xH/3n@lists.infradead.org
X-Gm-Message-State: APuU4Z+Pje/UJllwYm8QFYnm9MDeGykaImigr+N2+TDxnjzqJC9Zkkql
	YPXG931BF7Mf9wuak3HYO7HCFfUSaozYI/dzpjdb+O0tWyN8aVuZGPUVOz0O6POwa7s=
X-Gm-Gg: AZFdTZdsHfXwmCXLqNzC6t0cVRfZMCx8cewyDzIfulFVZ0EPJT3GbgEnmNO9LLzlx6p
	UnSVDrYjyEsvNO7ZuNv5Ao2RQ1yRryjfk6d6y5iq4cGEmnEHthIKc603q7OyyYXejWrZcduh4kZ
	pyrprA09gt2MAqmRgFglA0w1Jcvdt96ZiBNPVXqZmrbJSpbqM/MBx1+0fm6AFVcslM478UHhta+
	ozL8KeoyraB3kqe9IpXP5wQ63unk36SikQaxmMFkAUgIxveWZcRxJGuIm7zva7dLp1A/iJKV7m6
	FkB5rh0jdqZc88a9q3HcbWogyqiEXpMa/1JewlBJA+8DORwUKV4NUKewPtKvNJi08MxyimZ+HkS
	D8asldkcVRe/kvQEN0dNzMA2RYaeeXQiFO9+3zvnZ6KcEH3OYqwRWoyn386/+0GaHpO2wWTyUuI
	aemjoK83/qChONNauRRR+dT9lzmyoQth0UF8BjlElbF4sR6xUK+5QKS7IpGng9EtMNC3yA+nZQK
	cf/kxpzXkzMDuZYDJrnX4jr8o4wNF99FMsCfoThnM5JPZgdMsZd3MSAAcg7zLfzyD38c5l22qUl
	a5arV/qT3Q3siNaQ8aCz8ckb9apgyNy3wd0RbL6ZKMisOSR9C4Q=
X-Received: by 2002:a05:600c:3556:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bbeb8cb001mr228153665e9.16.1796659909535;
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:49 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:49 +0100
Subject: [PATCH v5 05/11] drm/meson: handle primary plane zpos allocation
 failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-meson-g12a-osd2-v5-5-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=gND3t8pfaHVfpUuWaJgIkCLNv/60/yjZBR1qvIynMH4=;
 b=vCnZFCUUH5Ka0ax3qKn+c9O6jVnGI82mYg1jQCus91fns0eAivaHpz5g63eJMn8ys1NIe1EQ+
 PGjn1A5a35yDKywJbu4vy94OwKCb9BzhBqi7IMyuRfzgzLCQXtvOzWC
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_161152_703970_2FDA1E69 
X-CRM114-Status: GOOD (  10.25  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
index f4bb94927409..224b8936135a 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -590,7 +590,11 @@ int meson_plane_create(struct meson_drm *priv)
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
