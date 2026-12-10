Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48AA4606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 18:57:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sP274O8P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGENJGJq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5pK1MgVSMOKvweGUx/5sGlqcm+WLSvtmQj8P6iBw5bs=; b=sP274O8PLEl5l1XEK3p0UE8aMH
	dgbZ2hrpF5PaB7GoLgzZqlCTr3ouymwS1vFxyIBCzjk8SWoBW6bG3IAdc2St/XcCRlJDz5fqGRSkO
	7BZ1G70n+ZO5W6Vai7cbvTIJALgvlSMRHXXKxxNd7HX/VRuIVpAuGGJOG2hGGr/sLYD8yK2rhtSLJ
	DRoLQcfWpwvQ/Lxmerofd8SyQgcph8jtWZxgovafmdW2nA4Lg32kucLbSYkIzUosnTifMHZMEHx8s
	EUk5cIyMzWlo2Y+fD/oBgBNr+70U6P+AcZgbjjVqpjJKcZclQ2Q+Qn3am3M/dBaboAQ6nLRmTY1UB
	kVUYeESA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjKW-0000000GLwT-2YU7;
	Thu, 10 Dec 2026 18:57:24 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbjKV-0000000GLwI-30Ox;
	Thu, 10 Dec 2026 18:57:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DD6BB600FD;
	Thu, 10 Dec 2026 18:57:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16BAB1F00936;
	Thu, 10 Dec 2026 18:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929042;
	bh=mSYazyAmN5rFF05tQ18pRzVj8o7Mf0pVDfXhyMKIwrI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DGENJGJqBJ5hWTc0/9u/SKz+Mq+Dzw3lYESFbviPnSG506+B5Q+j6h86ojeFgHCRe
	 aSIQeoqThvlLF7f0oaoPfdm7doZxZ4R4ySSsH8FKYs2GBCTSeklEi686lAdtJDSNhi
	 1tRqP1VwcrdDtSC5cjafJgbhRkF3EeTdTFpaoTlfMOsRU2wrhVs0hzC4NKn1mTocmC
	 VcdjIONQYm3CHhfCkz4H89SSQi/XIjE5yx4EhcVLfs/3Ca8yNJCqyO2eDHLhWYyE6B
	 foN5/rlNvuYm34uxwO65EVWWQ3ClxtyUyemBcKsyb3tqmsXfiqtBt3yXfUZqTjguCX
	 W9wNjOButAFfw==
Date: Thu, 10 Dec 2026 18:57:17 +0000
From: Conor Dooley <conor@kernel.org>
To: xianwei.zhao@amlogic.com
Cc: Guillaume La Roque <glaroque@baylibre.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	linux-pm@vger.kernel.org, linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Liming Xue <liming.xue@amlogic.com>
Subject: Re: [PATCH v4 1/2] dt-bindings: thermal: amlogic: Add C3 CPU thermal
 compatible
Message-ID: <20261210-transpose-preachy-279a708743c6@spud>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261210-c3-thermal-v4-1-ed58dd074bd0@amlogic.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7154508038077027643=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7154508038077027643==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="I0GUIsxfR4Q+Ln6R"
Content-Disposition: inline

--I0GUIsxfR4Q+Ln6R
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 05:59:49AM +0000, Xianwei Zhao via B4 Relay wrote:
> From: Xianwei Zhao <xianwei.zhao@amlogic.com>
>=20
> Add amlogic,c3-cpu-thermal as a variant of amlogic,t7-thermal in the
> thermal binding.
>=20
> C3 follows the same thermal data access method as T7, allowing it to reuse
> the existing driver implementation without additional driver changes.
>=20
> Signed-off-by: Liming Xue <liming.xue@amlogic.com>

What did Liming Xue do? You're submitter and author, are you missing a
co-developed-by?

> Signed-off-by: Xianwei Zhao <xianwei.zhao@amlogic.com>
> ---
>  Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/thermal/amlogic,thermal.ya=
ml b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> index e72cb39ac635..d125e92742a0 100644
> --- a/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> +++ b/Documentation/devicetree/bindings/thermal/amlogic,thermal.yaml
> @@ -21,6 +21,10 @@ properties:
>                - amlogic,g12a-cpu-thermal
>                - amlogic,g12a-ddr-thermal
>            - const: amlogic,g12a-thermal
> +      - items:
> +          - enum:
> +              - amlogic,c3-cpu-thermal
> +          - const: amlogic,t7-thermal

>        - enum:
>            - amlogic,a1-cpu-thermal
>            - amlogic,t7-thermal

The a1 falls back to t7 too, so please combine the entries.

pw-bot: changes-requested

Thanks,
Conor.

--I0GUIsxfR4Q+Ln6R
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr2DAAKCRB4tDGHoIJi
0ltrAQCVNNslh6FQ0ECwAJKncxaf7KtqhMl+a+vQyLIeZzT/ngEA66a21euL+C26
Wshb8LK/U/m/cOfRZbFlg0LJy7WAYAw=
=Wcf0
-----END PGP SIGNATURE-----

--I0GUIsxfR4Q+Ln6R--


--===============7154508038077027643==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============7154508038077027643==--

