Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA8AD606A686
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 20:06:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pk76bdZJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EHvojmmO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=ZRTkGWk4IMgBFK5o9km4YAKNh5YT+8r/P6KM/FXxPB4=; b=Pk76bdZJQGSvtOuHckHWLKThzk
	9eaqjPeT7g2pdZgv+FkN6jmy6pkHVkQe3qdVc5vpDhK/+yMfm4Js54Nk1utX1QEIQ96HGzF1jQPI/
	u6v1F6xWkYVYJhp7WD1F+Wn2YD+2jD9jslcK37l5hgsyL3FAHmM5BKJPY5uxkNx4jclxGzx3UY2Sf
	4bQcWdo5Rtb2Ec4kGKrLguCGHnYXLhSwK/Cp1rUC0gGJHgNxPnMbpezCsMmhEtAVQw/GIU3Z8Mcsk
	6bgL0p0qTdY+OKq29kJOl3AXVl6ZAT8u+6UrAuf2rkxPcKCsWA93BUhzx7ZV782nQvQPYll6UUfWZ
	MeNHlPPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg68B-0000000BQWz-2FDm;
	Tue, 22 Dec 2026 20:06:43 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg688-0000000BQUY-1mPm
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 20:06:42 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso917989f8f.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 12:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797969998; x=1798574798; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
        b=EHvojmmOBukb7gjpQV0c+antxhkK33SqC5aQqq3WzhaX/2ke5kzx9B8bAyzwmz3BZv
         VFeZblgwHD6/zxw51LpjXGUwm66ACAHUaenzayNDGTyShZwQWRNeyWMMoT3igDm8hyX2
         tYfH/7Xq9woihvpGE0SQmh6QsWhynRHcGHNTBzcX5JBYMLUGwW+GDGoFU2AOq+nxAm7i
         KEvE9drHlsivIC3t0g1JsjCe+hSXzNaYUbjK79h43t1cqjVJkaKggiKKzsx8qYmn1mJL
         TalBI8wAVv3xB+z77Nuf3xQI9NwRSvBqTW7+9X9s6Ikp+zaJgsTp81m51V2Yefd/Y47J
         ZdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969998; x=1798574798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n6JeLUfefnPjKgNmRNyFfxYMeme5fAsE3le6umZFyGE=;
        b=Bf8Ok6Et98B2jUncJXabIOi+zzhMVblpJMacQPsxsirEZnIi9WtwkCILODNNyk+3/r
         Luxp27DQZ9O6hKxBogjaIiL4mnsn3yxtgIZqRfTQYEZU3MBq/gtPEnKPqIn3AlhO2Bct
         3mUTyjdo8eB839BTfK4i/iaeC4CkrxB2m4el13sdZj8yvF7ZFYZtf4WVkC0Ia+zOiu9t
         FCjE8UDrgYI+MZSyLzLL9/DaJbROAklgN7AlRtGutxpmrCT272SLpVJD/w7ofoFtZuDQ
         H331TP5pDknAPkzMTs1LXoOGSwApD5C5HX4zkOYToVq2+nLMMjbzMfle93ytMsGvehYS
         D90w==
X-Forwarded-Encrypted: i=1; AL+hErEoHlMh6Q5KeJoO6jEBBviZPlzH9ZcV9qQomc4mQqj+bF6lThB5yPwdGVvtpVDdPpTkXbFHdUz8OKlTMSmn@lists.infradead.org
X-Gm-Message-State: AB4q+uHS1lR2OckfLo9SH+MRYI1VTCSL98BNgQ3MeJnEp75ksgJeUomZ
	8DQboPjsNuffjiXRTblp7+L6x74RUfDXJ++U4YGlUatLdSijz4XIzX96CjoDxNG9qw8=
X-Gm-Gg: AZFdTZdT+/fllM2Ha6tOHf4BWBenJJ9WMVFK7qQhlxhiM1goqCvsaCvKJPnhnPYRNDe
	g6dq3SkRoiFq+og4QxYLiLQWo9jAtpO3acOXg7nE1f+sSwkSvA8JrqSLJGMtMoVBLIcgmFKihsi
	yz5eerJ6LMgjXuDWAtpv/yGuaAevZy3jjrSi2lqsIzKro4IBtc8iB2hB8MibxvYMOYGEbGzuKt3
	CZEHOOaK/N9x62ptXsomJxLsjLrvPI5yAQlOiawRyw38EIKER123DS6xd5tR7e1XcyOKr20ptKS
	YxSMh4bTOJJhXiJ06uvU5TYZ7azDqJgI0yC3+RUHVFgx2hY3VMbkccs49HJZThSjEJMPX/XdG+8
	imR8ZmhAuboEBI0gj2pCMjnpjTKC5h8IxCKPjS4cUKC5Yghm/UGFm1fwoEH6U1/wmRgCv1nf6dn
	lWckP/5YFAgL9QZV0RZ6MS1yafl1yxguzHLeVKvKvOHyvbd6ihXON0HtYFSr/ymh8ZpTMXjdz8D
	oF/Bzw40L33Ymb0XPN/V8WcQ0upb7Ja8SOm8tqQ0VKL7zq512j6jHAPN+7hU420pIWtJ8LMlszm
	OjpxclYoch1cd7v4+BNmljp6hFBWg/C/EdSbupVHfAUzUdQqAHUrRF6Xn/mXY8IXmF3gnKXE
X-Received: by 2002:a05:6000:290a:b0:4e4:7bb0:8ffe with SMTP id ffacd0b85a97d-4effee7c909mr6451177f8f.12.1797969997987;
        Tue, 22 Dec 2026 12:06:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:37 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Subject: [PATCH 0/8] drm/meson: fix page flips after a vsync timeout
Date: Tue, 22 Dec 2026 21:04:44 +0100
Message-Id: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAOXXKmsC/zWMywrCMBBFf6XM2sEktUX8FXGRx9SOmLRkqhRK/
 91EcXfPfW0glJkELs0Gmd4sPKUC+tCAH226E3IoDEaZXht9wkgyJRyePOPAKwmeA6m27axSfQd
 lNmf6BmV1vf1YXu5Bfqk/teGsELpskx+rFXLEyOKPf4GJ1gX2/QM3F8iNnQAAAA==
X-Change-ID: 20261214-meson-flip-fixes-8de0335a0065
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=2637;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=QUhgOjO8qswkyL7f2amnc3j2zleG166jVbHOgFOn2vU=;
 b=Y82LncYgRudpxHaE1aUMQ8TH5PicOTfNxRj+OngsFa5BRMCAdcz9P/AN/3L0ioKCIg6fpL9TE
 Y8Ft8//N0LwCBtaaWyCRKdL+WZvDiG+wbddpybIAdnhGnFVNDu4WETm
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120640_496306_235CDE0C 
X-CRM114-Status: GOOD (  10.40  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series follows up on two issues reported during review of the
OSD2 series [1]. A late vsync can deliver a flip event after the CRTC
disable event. A lost vsync can leave subsequent nonblocking flips
returning -EBUSY.

To preserve event ordering, drain the vsync IRQ and stop the planes
before completing a pending flip. On G12A, RDMA can replay the AFBC
registers even after the IRQ handler has returned, so stop and reset
RDMA before reusing the table.

On VIM3, reprogramming the VENC interrupt after a timeout gets
flips working again. If the encoder has stopped, we still need to
keep the old buffers until the flip completes or scanout stops.

A flip can still be pending at unbind. The series keeps the CRTC
and planes alive, serializes unbind with shutdown and prevents
delayed commits from programming the VPU after IRQ removal.

Checking the teardown paths also uncovered a bug in the bind error
path. If the CVBS encoder probe fails, the driver tries to unbind
components it has yet to bind. The first patch fixes this.

Testing on VIM3 also showed that changing HDR_OUTPUT_METADATA alone
turned off OSD2. The HDMI bridge requests a modeset after the helpers
have collected the planes. Restore unchanged planes on the next vsync
as they won't get an atomic_update().

[1] https://lore.kernel.org/r/sashiko-outbox-254912@kernel.org

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
Guillaume La Roque (8):
      drm/meson: only unbind components after a successful bind
      drm/meson: restore planes after an HDMI HDR metadata change
      drm/meson: move the G12A RDMA reset to meson_rdma_setup()
      drm/meson: stop vsync and planes before completing a pending flip
      drm/meson: keep the CRTC and planes alive until DRM device release
      drm/meson: serialize component unbind with shutdown
      drm/meson: serialize commit programming with IRQ removal
      drm/meson: keep the old buffers on a flip timeout

 drivers/gpu/drm/meson/meson_crtc.c    | 332 +++++++++++++++++++++++++++-------
 drivers/gpu/drm/meson/meson_crtc.h    |   6 +
 drivers/gpu/drm/meson/meson_drv.c     |  74 ++++----
 drivers/gpu/drm/meson/meson_overlay.c |  20 +-
 drivers/gpu/drm/meson/meson_plane.c   |  63 +++----
 drivers/gpu/drm/meson/meson_rdma.c    |  14 +-
 6 files changed, 347 insertions(+), 162 deletions(-)
---
base-commit: c4b75eeff93cf05527ce68286612324f7ba2e084
base-tree: https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
change-id: 20261214-meson-flip-fixes-8de0335a0065

Best regards,
--  
Guillaume La Roque <glaroque@baylibre.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
