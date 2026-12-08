Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0563A606A33B
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 16:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1tRxUvwZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z4I46ly8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Date:Message-Id:Subject:
	References:In-Reply-To:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9TCkSiMUd0AAahOmIbn5s8J05p6DV62LS8WXoTGV5IA=; b=1tRxUvwZRxe+8H9RE2QmvAYRwT
	J6ulSIOMBdnSudcYKg9w3lOE2uDI4Vl+n3D2PDAKxPlCBPJ4ufZXyhWcS1pCIECA6K0myR++Tle2A
	OmUIsrA22ZdUbttKG1TL1KHKkgU2I8sUya9lOKjUdsIfhwOddaF8m8xeFbMXzjfZ6MKzsmmWv3HDD
	3ehCo7U+UF0bUsvs/Bf210GNel0F2/sYbqvMzfEx3FINdvBnvy/FwjSrzWMFJI5wFtjVdQGC4aQW7
	f3bpooWUFcj3uDe2LLIAaLpXubTDR3Sr+qZ7r7aTzxLNy4kyHgqkg68hvw7vtVAZz8rGC4+83755X
	bK4AWYVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayD2-00000009eva-0wWb;
	Tue, 08 Dec 2026 16:38:32 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayCq-00000009eo1-1oZs
	for linux-amlogic@lists.infradead.org;
	Tue, 08 Dec 2026 16:38:29 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso48202915e9.0
        for <linux-amlogic@lists.infradead.org>; Tue, 08 Dec 2026 08:38:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796747898; x=1797352698; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9sX7yX37fWDOFvfn55P/CPjjg2xOI7cIh0MU2sOdBHk=;
        b=z4I46ly8ckQQzx2Fom7wnjLvmR6eKOkT6H+6kJJ+EWpFyO/k2EFSqD8DqlTLvDzezR
         0GfYm62gddaGN4QLfYvtk8XbANx3IK8zXuHEfZaotzs/0Rmx2Bcl1uXp+7TZgha3m78E
         TWayAIjmRe8FP1EShR+ZtnBXkohxD70dXZ/zvMLA09MbivzleuJ+WvyOvEMCEPpEJ7ce
         aN+0BMn9GEs+41MqNs+EjZdjgFfrFKZI8jrCgHi0dI0XliHLyDu04jxdAcUyt9w3ZAo0
         jM+9YteAMQLQdfv9K23lv0e1HnoKFy9H0Vlz9yxjuwy70RJXcvVTdoN74qFQ1FbQl9xG
         oYXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747898; x=1797352698;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9sX7yX37fWDOFvfn55P/CPjjg2xOI7cIh0MU2sOdBHk=;
        b=RVFrJvf9LXJ5umHmJAKC1bd43FH28NfBWgYGfzzECJoLBSworbT6sPARgL6VpVB3bh
         sQhKpXJt2IDbinwZKy8Eyxe80+K1kNwnO5zVc8mUNsOKaltLstTxwlLywSFnTvTSCyXO
         2AH5KgoHHpFiudppFZnSrlygp3SMCEyv/e9dpSj0J5thapIdle0Oqty80A7a9golccA8
         COjSE9iKoLehMubmCBzjUqULgydH1YwfuuOH0MwiyLZ6SfF3P00v5PNL+RNOMlboO4xg
         DcygWa3kk6UKq4OFIypoRTnjg9F6y+fuYRiLwn/serk0tjSacBNKK1a4b4WIFBSPPB+H
         ipag==
X-Forwarded-Encrypted: i=1; AL+hErHgXk2QrVDobOB9P8D1i8Uj13FLr07UM0dPENPGaDJ/bzFHncQJuzn+oBlBQTvFsnYQIsCgB67SXc2hyEHV@lists.infradead.org
X-Gm-Message-State: APuU4Z9TwpariFTF9/oz/NJg9KF2B4q2OYyqPsyDTL0Ns23owAy4lbCC
	Jon1AqxJuxALzZ0xyO/umnyDk/UL4oNiEcbzUQiPZQK3mwleMm/f+1Y5gz32v8yIjuwG3u1A8eG
	P0mf6
X-Gm-Gg: AZFdTZe6jdtnfwQjQcbfe746qfWswhqsKkB+RZGapvSdpoEHktk3VyioLrb/LP89g12
	aPjSxYihQwG3nvSWkym/1uyI4UNyRdbT9fWHjW1NIJ4R1qgF5nqyVywiHaRsiDpTJcGJ/BmdWl9
	+bWylWek66c0Po6Kzx8s7eP2RZ6s2u9Q7DS4dCoxHtrqD1swzW/adwiccHhyZN1Nuwi+G7p2Jek
	eDynSEATxHC1jANMU2sxoi/f30LIP1s/XCdOKiNf7h/9Q6mSt0yL6Jd8D9Vvk4zYtIsMoo3cWgI
	oAGcxW+FpvTUwonGNaTT7gef4DgOYhNIqWdmRVbElkFMwEpjgQ0ZmniyqhTpt4YJJYwRW/lg6Fc
	o8rNQYi8/3IQP4fSGYW5f5X3aosMbu96qbDC5DuHyZfq6MvbSLbFc2Czj5hHoznVGLkZO9PS3++
	B7SIufS79adhY2pyS4gZ81PLeOm2u+k0dHbiWwm2icp/wM774V/GFmKtRRpTh6gTDbkIYK3lCW5
	elwd1QdcKczSW1zRp9du5sCxVM/kNvryoAKpmNa90WEwvbaMZc3R3VsUvfJfzoUgqK2sz2ah7wK
	CK0BSEKPBFp0QZr2X/Dt4uI1igYeFikR+PwK+4TK+Nq3HCkwFgg=
X-Received: by 2002:a05:600c:8484:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bbeb6030b4mr311910985e9.0.1796747898185;
        Tue, 08 Dec 2026 08:38:18 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm82805995e9.8.2026.12.08.08.38.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:38:17 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Guillaume La Roque <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>
In-Reply-To: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
References: <20261203-meson-g12a-osd2-v2-0-8a4a57d32e20@baylibre.com>
Subject: Re: [PATCH v2 0/9] drm/meson: add a second RGB plane on G12A
Message-Id: <179674789747.2690485.14154802167031861824.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:38:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_083822_441432_A952BBF2 
X-CRM114-Status: UNSURE (   7.02  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 03 Dec 2026 20:21:46 +0100, Guillaume La Roque wrote:
> VD1 only accepts YUV buffers. Add OSD2 as a second RGB plane on G12A,
> G12B and SM1.
> 
> OSD2 supports linear 32-bit RGB buffers, alpha blending and clipping.
> Scaling, AFBC and interlaced output are not supported.
> 
> Tested on VIM3 with modetest and atomic KMS tests: 1080p, 720p, clipping,
> framebuffer offsets, alpha and enable/disable cycles. Canvas pitch limits
> and devices-only suspend/resume also pass. A green 100x100 OSD2 plane at
> (1000,600) was checked against a border drawn by the primary plane.
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/9] drm/meson: honor framebuffer offsets for the primary plane
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/73a6f441e946b586dbe9862896f5575ddcf601f5
[2/9] drm/meson: isolate primary plane scaler setup
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/929ee42f26ced226416456e10e649759e687d577
[3/9] drm/meson: keep RGB scanout state per OSD
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/f73d19c83a67eda148846c75814fcaa28256a80e
[4/9] drm/meson: parameterize the G12A OSD color matrix setup
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/bbca4ffeaa05994d1091c7970125dd0d2a2c07b9
[5/9] drm/meson: handle primary plane zpos allocation failure
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/e3e6d94ed89f061eb589d862bf417019c5611082
[6/9] drm/meson: select RGB plane registers by OSD index
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/81033b5f59b47d7f57a1c6a7b62d76f3edeaf3c0
[7/9] drm/meson: serialize OSD state updates with the IRQ
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/28eb538a479aa18706aa7e773a143615c934dce8
[8/9] drm/meson: clear pending primary updates while disabled
      (no commit info)
[9/9] drm/meson: add a linear RGB overlay on G12A OSD2
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/1fc19b0580073a577dd996939b57365958ce7354

-- 
Neil


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
