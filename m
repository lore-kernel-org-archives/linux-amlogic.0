Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C65D606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:39:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pbU72/Ar;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5Rt73gZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cHxNf6BjkKEZa4uPg0/Ni5VVgPiJ4kLia7kL9Qa5klI=; b=pbU72/ArFXH4Ob9R3u8BJzexdN
	Pk+MacVXY0u0O4vW6FdxRTD+h7vxr9oEV1C111LbkaFm/h4sQWQprX1FlIv10MCFMm4Ui94447Vsi
	NOruR7SdMx8BVIiTqeaADyb9ViC0FbJwLq/sESpDZo1iLY7dV+rVs1IdnDZiRPMaENUYT/bf5e2zk
	un7UV+pTq6gq8T9++QPeskPIf7HncD9fMPCD3TwaQfB5oGlVkx7/r7JXtzFFK9rzZIbvIhNmPmTQP
	k215xpYK7b2kq/G2B+GA/HBB0n5A23Gm7+YvA+BPXsggqgrE1dQQTa8xFJ6Y08Tlo7JQrKLUfDyy4
	zIP6sPqQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiA0Q-00000002DZt-2bKt;
	Mon, 28 Dec 2026 12:39:14 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiA0P-00000002DZS-2uqw;
	Mon, 28 Dec 2026 12:39:13 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA59F605E2;
	Mon, 28 Dec 2026 12:39:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC5751F000D9;
	Mon, 28 Dec 2026 12:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798461552;
	bh=ruaCvGO01M2uFWjFFjFxRa8tJ1581DmG7ce+DnxeohA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=h5Rt73gZ3Z/OT8EKvKl8GCLOvof5FiPuCoLvlK/osPJhIAuISSOnWQhKuC2gF1aMX
	 XuXi3xVNsGJ9KV5ran+BCM64BDop0V0bmli8izd/yCcEQto072IT3hGtJwFeJ7vWRu
	 v710lcQ0JJ/vj6cu46FYJVVX4HqrQCS9pRbvNDhhf6N763c1RIu6nDscScj9PphC7n
	 7ziVEFKUjpSvxq50fgYSZ2C6Ejc5LUpD/DsVsvPDPunW7prA0Fvyej8oOblcFkJRN6
	 JMN20NmapWEfTRg2L0YdqULp3Plcvdi37i7837VCOiKY7svdm1VcYhUP4jJdGzhaFI
	 EC9eUOjgH21Ug==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] dt-bindings: usb: amlogic,meson-g12a-usb-ctrl: Add SC2
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
References: <20261220-sc2-usb-v1-1-e87b05065763@gmail.com>
Date: Mon, 28 Dec 2026 13:39:08 +0100
Message-Id: <179846154873.103090.17724564236925769429.b4-reply@b4>
X-Mailer: b4 0.17-dev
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-20 13:30 +0000, Mayank Raut wrote:
> The USB glue of the Amlogic SC2 (S905X4) SoC has the G12A register
> layout (two USB2 ports, port 1 OTG capable, dwc2 for device mode and
> dwc3 for host mode) and works with the G12A driver data. Add it with
> the G12A compatible as fallback, like S4.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
