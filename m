Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52FC9606A320
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 20:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p7xtpOY2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cbu4AUF3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=geKSu0wNTPwbKcseMw70zmHQPrlIICghzdsFmFgenxs=; b=p7xtpOY2Xd6mLdLbPjTsab36JU
	Ung/GYfwhRhRbMTw34Z5mT/TQR+qKqQPZjNUuklNFSiWqpmGix23Z/oefnq3dw267Hk4JYN6d6SeF
	AuHgf1m00IeOAvz7ti9WOev1WWJVFQXH3Z9VHHT0zfAA5qX1XvfXfADCRIcN1ujo2+C+LAJyYe74r
	rRDMbKYlOhm33lzuB24oGb6mfwN0izJIdwQBT5ZlxFntCxXMNMWzpZR0K++hhYAAZwFjqydqLH9VW
	zxgCcXoAdOUMHj3hQ0ClHKASHDaYYWoB0P1D3WSgDrOa9M3SNavKcUxuzR9LbzIPeVi6Gp9sGQJWl
	PJOebmUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUdQ-00000009Nm8-1jc3;
	Tue, 01 Dec 2026 20:39:32 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUdP-00000009Nlv-1JgE;
	Tue, 01 Dec 2026 20:39:31 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7940F60222;
	Tue,  1 Dec 2026 20:39:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC0E31F000C1;
	Tue,  1 Dec 2026 20:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796157570;
	bh=eYl5d2Kn1SUYF1xr9uijrku4tu23zEJu91WmGnmtB4o=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cbu4AUF3orVOAhhqWXLT/DH/M5WsanOpS7+c4he4QdsFlt0UU6CRF57XDWnJxE/FU
	 pSyLXyPDtoH4O1P6s5qCbU4okPTc42ECojjZPLlXavQBjS26iYHGMIIcOjOy8f8odK
	 HsRXuvpfheIx4xJEnC1zABziUtgktnqfwxOMxECxroRYGxILR2I5pvzZ4MI5xGhJYj
	 iA7V3vykUQIhD6SFc+fDigazHsj0BVPyVJ46zvqCRQOjXaXUg+mpExjn5fd5QbOvlw
	 o5HzMMe2JloIs1L1tzyOfv9lFbOVzFdwKPHTIPSGGtUIZ6Gk3KfFCSyo4ojwHlUrU/
	 PiTVQplWEzKGw==
Date: Tue, 1 Dec 2026 14:39:24 -0600
From: Rob Herring <robh@kernel.org>
To: zelong dong <zelong.dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>, linux-kernel@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-can@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: net: can: add Amlogic A9 CAN controller
Message-ID: <20261201203924.GA3845315-robh@kernel.org>
References: <20261120080820.3340646-1-zelong.dong@amlogic.com>
 <20261120080820.3340646-2-zelong.dong@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261120080820.3340646-2-zelong.dong@amlogic.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 04:08:18PM +0800, zelong dong wrote:
> From: Zelong Dong <zelong.dong@amlogic.com>
> 
> Add device tree bindings for the CAN-FD controller found on the
> Amlogic A9 SoC family.
> 
> Signed-off-by: Zelong Dong <zelong.dong@amlogic.com>
> ---
>  .../bindings/net/can/amlogic,a9-can.yaml      | 65 +++++++++++++++++++
>  1 file changed, 65 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> 
> diff --git a/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml b/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> new file mode 100644
> index 000000000000..dd4ad6147f2e
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/can/amlogic,a9-can.yaml
> @@ -0,0 +1,65 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +# # Copyright (C) 2026 Amlogic, Inc. All rights reserved
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/net/can/amlogic,a9-can.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Amlogic A9 SoC CANBus Controller
> +
> +maintainers:
> +  - Zelong Dong <zelong.dong@amlogic.com>
> +
> +properties:
> +  compatible:
> +    const: amlogic,a9-can
> +
> +  reg:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: CAN protocol engine clock
> +      - description: CAN filter clock
> +
> +  clock-names:
> +    items:
> +      - const: can_pe
> +      - const: can_filter

Drop 'can_'. It's redundant.

> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - interrupts
> +  - clocks
> +  - clock-names
> +
> +allOf:
> +  - $ref: can-controller.yaml#
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +    bus {
> +        #address-cells = <2>;
> +        #size-cells = <2>;
> +
> +        can@3a8000 {
> +            compatible = "amlogic,a9-can";
> +            reg = <0x0 0x3a8000 0x0 0x383c>;
> +            interrupts = <GIC_SPI 82 IRQ_TYPE_EDGE_RISING>;
> +            clocks = <&clkc_periphs 0>,
> +                     <&clkc_periphs 1>;
> +            clock-names = "can_pe", "can_filter";
> +            power-domains = <&pwrc 2>;
> +        };
> +    };
> -- 
> 2.47.1
> 

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
