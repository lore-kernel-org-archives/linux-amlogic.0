Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C99606A330
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 19:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iaDHODuM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b57GRX0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=scR4el8mYmDQGh2uoODfTkDUsd6XvzK8ojdtoB4/xVo=; b=iaDHODuMHNTBRGEtBb/JXaW27Y
	kWWx2in5tqK4cp5Req9yrD1f7v4/gcAU24yd/Tbt3EB9WZf+sdR3m96/kj/zvVEFgfirpA7//raHB
	Y8wRXR2dvM0pab/VZZRTKucHskK23HQt5iyFfrJ4rYgOrUOheimIJ1r5jPynzBiwCFMXJNQS/NZDV
	pnMeF9GbB08fnbKbyVb3vA1xlm1VS9Cu22dW9uY0FAs656rUhaA2zHCBkTLuT/Mr2wmySs5hwKFmJ
	YsSi8c3D+tB9vNkOen1yEydd0dbXOCVvS60c83nLk6OV5Mrj6CpEBmaHmdsI2TTK5dzRcqx0GaBhJ
	alx6e0FA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjBc-000000097WG-1Ozx;
	Mon, 21 Dec 2026 19:36:44 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjBa-000000097W5-46aP;
	Mon, 21 Dec 2026 19:36:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B8371446F4;
	Mon, 21 Dec 2026 19:36:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5CF71F000D9;
	Mon, 21 Dec 2026 19:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881802;
	bh=JFV4tx2YWWN07Q3DszVheYSAPh93zsaMeg4K5toRMEk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=b57GRX0azsqas/l+o/ZhE4wRL1ipojua3dDXNTOXabGFclGOzVSjA9vSRz+qOY9DM
	 75/E+3UMWjxzoEtNwyxNqsrFWqADq2L4A86Fr8U384JA5GTVI6k7Xd6t6gUh0q9Had
	 /okKNOnBncA09rWcskARqTSXKbJvqmYzvcbMjr/5FmZnf2uPCmZXUGd8ALCmMULa1f
	 q2zo0mxOgBhS5R4aetuxGRts4ZCHRpAFP4lsqazQxMCR4TBGj/QzsFm0FoDNOQt5FV
	 c3XkR9ayhl30yP8448EC6HhoEfqMPai/pxdWYOIUOM7vCWIZdmJHhfJd2Y8m1Vz7eu
	 h4YY5W7OcdlRA==
Date: Mon, 21 Dec 2026 19:36:37 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Olivia Mackall <olivia@selenic.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-crypto@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: rng: amlogic,meson-rng: Add Amlogic SC2
Message-ID: <20261221-moodiness-splashy-97c414ab4065@spud>
References: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-sc2-rng-v1-1-e62de520b593@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============3707507204893069568=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3707507204893069568==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DDJPuRK1U1HV2pks"
Content-Disposition: inline

--DDJPuRK1U1HV2pks
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DDJPuRK1U1HV2pks
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayl/xQAKCRB4tDGHoIJi
0plQAQCXvdokhdC1p66keyB+0v/JJwrvS89LnJ9zh6TzyaPjdAD/VyZV44U+CU4W
OX6Nguofz2Zg8uqct9G/S6+tB5IKRQk=
=Z9zc
-----END PGP SIGNATURE-----

--DDJPuRK1U1HV2pks--


--===============3707507204893069568==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============3707507204893069568==--

