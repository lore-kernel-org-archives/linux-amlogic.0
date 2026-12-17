Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA206606A331
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 20:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TL3leQ5X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhYrmU0f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HA1UT71V0PbeMjcxVICWUz5Pq2sJ3g3PrlqZph1CLzs=; b=TL3leQ5XM/mcc2ctMp+MO/h/kS
	qt4htntqPBqDG44ImHaje5sYb42HtBtDL9NKAWvyyeO/XimLmtUvm7JHdoIfZYG6YiBDQYeLYVw7h
	nAEIVxc68cIvpZAaVqH+T2dCFHfaCWA+ml/wa6aqwV0Am6hoQafB3WreP+sZQMCNXa35qhRfNm+PF
	q2IynZiBhUMNEoBFve9kJMQmjlsr3BRQ0vBm2+ms7dR5El+IAk56DYsnKn+ZOvRUXPoCvde/Ygwen
	v5A/XlDKAIuxT9mwxJK1Numc4KJ2pR5RK0+zKsYV0YhMYwqxGsjNQvyjGJI0GBa34eLXiDOjPP15D
	z85Bvwkg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHtq-00000000Lde-2Uho;
	Thu, 17 Dec 2026 20:16:26 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeHtp-00000000LdU-3sHm;
	Thu, 17 Dec 2026 20:16:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 287A16226E;
	Thu, 17 Dec 2026 20:16:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54E391F000D9;
	Thu, 17 Dec 2026 20:16:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538584;
	bh=DE0+90sSzJzp9NPZKpl3Xr7A+gy4bMeZv8GSkAqHtiA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bhYrmU0fZF9sgrO4cqh5et7psnLqrzIHmM/UN0F7FIwOD6wCZGUI7D4H+rP9m7jfm
	 UHlBPRzH9diEz5NI4NB7rZnCKipJjUyq4E4Sb1ePOqT4q4JFReAw/vbJwS1bjVJioj
	 8mqzEPwxgoUR41p19T6HwRMbHGqbz+dXppNYZKG4g4iBEeAFrZZkqdabI0NvGHeNZW
	 q23msNQq+OQkWapSkA2won+TVDsH38s48HIbddpU6/hmfB1kKAAwA36UL1P5LMlawY
	 s0/d0iPTzAs1nFBXRItExDjs5gfwlaS20JzcEVIIr9zWCJJt0dExvSpmVbUX5BS58i
	 FlQoLymUpIyWw==
Date: Thu, 17 Dec 2026 20:16:20 +0000
From: Conor Dooley <conor@kernel.org>
To: David Lishchyshen <david@daika.dev>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: arm: amlogic: add Xiaomi TV Stick 4K
Message-ID: <20261217-headlamp-running-1ac585e7fc2d@spud>
References: <20261217123324.454337-1-david@daika.dev>
 <20261217123324.454337-2-david@daika.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261217123324.454337-2-david@daika.dev>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============4740672022595588709=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4740672022595588709==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="kZB1PLRHKPyqzT4Z"
Content-Disposition: inline

--kZB1PLRHKPyqzT4Z
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--kZB1PLRHKPyqzT4Z
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayRDFAAKCRB4tDGHoIJi
0lsVAP44KTTr49+m54BFZDdqMosaamymD8QdSPzQz1G1XzaGBwD/ZqBaFwSvKHsm
EuSaF3UufstvizdyHSN7X2Z7Is7DOAQ=
=yYKg
-----END PGP SIGNATURE-----

--kZB1PLRHKPyqzT4Z--


--===============4740672022595588709==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============4740672022595588709==--

