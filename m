Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE0AF606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 04:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I53IEpwe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ChMRtgy2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ug3oRLi3FKukeJefFB8e/KXzwd7kC1xlQ3JY/pMtGsk=; b=I53IEpweHKyzbiNJF9Ug8Qcspg
	Lk9/2u5w1wucjwpfENgLZHKdJj3cX2NA7mV2CiiOZU3kbiinfWqWcwwKt92Tm+75phAYnbvsx/1S1
	LA+EWd5YxRgZppB9FyRigvbJRGLhK/NDrxfsJe/ZAuvzEwbK1lUtq8tSnQGt5K3iCvSwo6LKiFAF6
	nyBCfWIDTXwi1XhL5fLlz4ZQaS5RbU0qO0YN1sw2MUKD9n3UH4J1+JvPWqbZxBjskma3UD3PSg4qB
	mKDzKoZRX31R+E2jOOWvvbTOMvKrdpXJK+So4usux1HjFVNKFUAOFGUt1OjoCUoL216wJAGuWy5TQ
	N+gFmlwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKct-00000009cQa-00F1;
	Tue, 15 Dec 2026 04:58:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdKcr-00000009cQR-1nNe;
	Tue, 15 Dec 2026 04:58:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0256B6183E;
	Tue, 15 Dec 2026 04:58:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFA2B1F00936;
	Tue, 15 Dec 2026 04:58:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797310735;
	bh=6V3zM9kUoB8ow3f2KCdHw9fMq+vSha2oyxoKPVyZXSs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ChMRtgy2inA/RRBXg0IhKgbiM44Snb01Wope2ZL7onXxbQpmEbod8XHieGKssJGua
	 VyW8gfMIuUCTi7KqKymfyq5tHQuLwagTmnGtHbkGoOV781OdJRwGGMCwH0X6Ag5Eqx
	 +d5WFYHmootmQG0isXai3tkAqVwlQNbgVxD59rB182Gihif/HcNSALJyfjyWDwInBw
	 yzSX1IeUdABLvj/OnFJBSH/HrQyFmoMWpyJb2Bl4Sag3dvOo6hKQKFhhzFhjPjj8Kl
	 mv8az3JejLZhlu1CnPPZYnJnovQc0RtGeKA0b5sovehuL+F/477Z0oZox0dGNZAOdo
	 DZOyruJmZj6SA==
Date: Tue, 15 Dec 2026 05:58:52 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: Conor Dooley <conor+dt@kernel.org>, linux-kernel@vger.kernel.org, 
	Kevin Hilman <khilman@baylibre.com>, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Jerome Brunet <jbrunet@baylibre.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Zhang Rui <rui.zhang@intel.com>, linux-pm@vger.kernel.org, 
	Guillaume La Roque <glaroque@baylibre.com>, Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v5 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <20261215-handsome-discerning-pheasant-8a610b@quoll>
References: <20261215-c3-thermal-v5-0-6f240546e666@amlogic.com>
 <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215-c3-thermal-v5-1-6f240546e666@amlogic.com>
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 15 Dec 2026 02:33:23 +0000, Xianwei Zhao wrote:
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
> 
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
> 
> Co-developed-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>
> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof





_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
