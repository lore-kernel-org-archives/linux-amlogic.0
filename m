Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5BA606A68F
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 08:14:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GrVBAJeD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbC5hvz6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IwF8t/rB7NmzMELHiMjo1AebCU36r9hiDCtSNWopqOg=; b=GrVBAJeDwoJ36ulUGL95UFXWVZ
	n+CmkGPXPDhfeZhSWCtpZgWVkyNmiC6DiQEOPfTjmhvpK/qcMWzXzZnIHzFd3qYv+2JWv2Xf+npLW
	pMeBFcSLIAXs6rNq0l8/yhwAVC+gojWUmdgEOj+7JKptEpHPGl6n4Cwa8115YrYX7z5wyTE1rsYFm
	a2f4etR+8U6nB9stIw1dBmv3t6nYuJNohFfzZ4ro9Q4OH2QEBiV3Kgmf76S30XUEGxT2oMvZjBfsi
	HdDeJ/rcfjeL+MwCtjotFEhgVyXdiKSDr7d2TMMFXulPN+VazxYpXr68wtDj8ytZjvQP76UlXGN7l
	AOQzswwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHUU-0000000CmNU-2JBJ;
	Wed, 23 Dec 2026 08:14:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgHUT-0000000CmN5-3R4M;
	Wed, 23 Dec 2026 08:14:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B61843AB1;
	Wed, 23 Dec 2026 08:14:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D191F000DA;
	Wed, 23 Dec 2026 08:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798013669;
	bh=Hp8zHYjSH+MfQlzTfss76FDKe97ednRIY3SBzeGkHlA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dbC5hvz6MIXOp/dzpBMzHG8ET+eYJGV063dS/VDeWdlKoOEVxP4eTP62H4pADOiKR
	 IjXunzDBsXlRSpimYWlWcfhLASesrnm8+ZaMfBMvz79qM03kVRJFk5ZzFdUuNd2VBg
	 tkFZd6rJim7HkwCqjM332ALy2m1RFqG+qQiSvYoOiAjfd1dlZxVVxpFmyTWq2PSh4t
	 urDXWhEEVSylKB8piDBYqAGLBZqccsjdJx6KKSdhiaEMsYYLHbSgLjk5/9MeZOBHwx
	 9OCPwR5cI0J/C5Rugmqnc0WRKQ5OYAl7waxALMjWvawiIBhK19lkexuvWTXm37qmd9
	 O4M+27lMay/BQ==
Date: Wed, 23 Dec 2026 09:14:26 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ao Xu <ao.xu@amlogic.com>
Cc: linux-kernel@vger.kernel.org, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, dri-devel@lists.freedesktop.org, 
	linux-amlogic@lists.infradead.org, Simona Vetter <simona@ffwll.ch>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Neil Armstrong <neil.armstrong@linaro.org>, 
	David Airlie <airlied@gmail.com>, Kevin Hilman <khilman@baylibre.com>, 
	Conor Dooley <conor+dt@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 01/20] dt-bindings: display: meson-vpu: allow RDMA
 interrupt
Message-ID: <20261223-sassy-flying-shrimp-6c2bff@quoll>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-1-f693ed1dc1d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218-meson-vpu-pipeline-v1-1-f693ed1dc1d9@amlogic.com>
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 18 Dec 2026 13:47:52 +0000, Ao Xu wrote:
> The Amlogic VPU embeds a Register DMA (RDMA) that can replay register
> writes on VSYNC events. On GX and G12 SoCs, the RDMA completion
> interrupt is a separate GIC SPI (SPI 89) in addition to the existing
> VENC VSYNC interrupt (SPI 3).
> 
> The current binding restricts the VPU node to a single interrupt.
> Relax the constraint to allow one or two interrupts, with the second
> being the RDMA interrupt, and add interrupt-names so thedriver can
> look up the RDMA interrupt by name. Existing DTS files that only
> specify the VSYNC interrupt remain valid.
> 
> Signed-off-by: Ao Xu <ao.xu@amlogic.com>
> ---
>  .../devicetree/bindings/display/amlogic,meson-vpu.yaml        | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
