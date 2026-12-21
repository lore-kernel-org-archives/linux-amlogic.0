Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAA6606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 19:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ky5yZZkT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C+cFWyLR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	In-Reply-To:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date
	:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vGqjvoe5eNQp4e84pHUOltyNMPwfyGRIQumNiLN1S9A=; b=ky5yZZkTvUWQjYaU94tvEuA6q9
	XZ2TFub/o3OoXgJFzl1hwWwQ7BLtSWmGTmcAswLSheCjm3sPuNnRhTyWYUwwzUtocGeCPl0OUuYEv
	rqUnLd0qUrN5Kxl01SIvwcrTd24dOGv8ou4Xz9n1B1DrgHr0ho3v+NsoTuR9KfQ5nNmOkAd1VkpWz
	48tYU0K9YKCUUrbg9nTkAP+FJINsq2ySQF5B0Ut2xsfOczESDfgIyQkou1MFYOd66e32YtckQiWMm
	Mm9XFsVgtLII7pCI2mPs1yT34PQYiKjY7pgzwlbMicB82FEpu+Be8ZxnTQbQGUoMDpzTtNe6usJis
	37n2vRKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjDO-000000097gh-3FS2;
	Mon, 21 Dec 2026 19:38:34 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfjDN-000000097gX-41be;
	Mon, 21 Dec 2026 19:38:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 33EF8605EC;
	Mon, 21 Dec 2026 19:38:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FB261F000D9;
	Mon, 21 Dec 2026 19:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881912;
	bh=ccJF4+015IyubYoPOTEiV+U1ygqpbVSQnyqSFkxfJFY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=C+cFWyLRuNsW6et2z2gPZoC1GjsBJ5FW4qLPHFR915UVVKdnmfY2MTv3ImU6yuqKa
	 +5poku3LlG92x3PBFMw95OCGF/vivwfToYi0ItFqzA3LbETT7Qs+LwS2kUgqvsn+nG
	 cZYA6tDkpJH/c54zAN/LkdRlYFLF+5W0fHMLIDYeRlb2TZ463/el2aU4HjQCi2M2H9
	 PyRu9V3GbUwJdEkDNlhKbkAlCueFFkBsy9M099MLBkBaJB9GFyfrK/AvjYIpPOmrFx
	 gvvPtj1I1/42h9yzAhqFfylYNwlN4cw5UDq9PuEozazZOJKQIU5zpdoBaHY54ZCAeq
	 U42IT5jAql29w==
Date: Mon, 21 Dec 2026 19:38:28 +0000
From: Conor Dooley <conor@kernel.org>
To: msingh2127@gmail.com
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: media: amlogic,meson6-ir: Add Amlogic SC2
Message-ID: <20261221-spiral-comment-57180b2623ae@spud>
References: <20261221-sc2-ir-v1-1-218f266fdbb3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
In-Reply-To: <20261221-sc2-ir-v1-1-218f266fdbb3@gmail.com>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7667414531169554924=="
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7667414531169554924==
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="cOm+IE3XwjE9wXtX"
Content-Disposition: inline

--cOm+IE3XwjE9wXtX
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 12:01:09PM +0000, Mayank Raut via B4 Relay wrote:
> From: Mayank Raut <msingh2127@gmail.com>
>=20
> Amlogic's SC2 (S905X4) and S4 device trees use the same IR receiver
> binding, register ranges and NEC decoder configuration. Document
> amlogic,sc2-ir with amlogic,meson-s4-ir as the fallback to select the
> existing hardware decoder support.
>=20
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s=
c2.dtsi#1440
> Link: https://nest-open-source.googlesource.com/manifest_repos/kernel/+/3=
826944a9160b6e9b8cc883d9696bc516f4cf019/arch/arm64/boot/dts/amlogic/meson-s=
4.dtsi#1774

What is the point of these links? The only sort of links you could in
theory have for a patch like this with any value are documentation of
the device, not some downstream kernel repo.
Drop if respinning,
Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

Thanks,
Conor.

> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
> The Amlogic SC2 (S905X4) is a sibling of the S4 (S905Y4/S805X2) with the
> same peripheral register map for most blocks. Mainline has no SC2
> support yet; this is part of a set of small series adding it, ending
> with the SC2 SoC and Jio JMSC200A board device trees.
>=20
> Testing: Built on next-20261217 with the combined SC2 series.
> The revised device tree has not yet been booted on the board.
> The IR receiver is disabled on the Jio JMSC200A. IR reception
> and hardware decoding were not tested.
>=20
> Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> builds, hardware tests and drafting these notes.
> ---
>  Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.ya=
ml b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> index 27c89f8f8c3d..ffc41b594427 100644
> --- a/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> +++ b/Documentation/devicetree/bindings/media/amlogic,meson6-ir.yaml
> @@ -20,6 +20,9 @@ properties:
>            - amlogic,meson8b-ir
>            - amlogic,meson-gxbb-ir
>            - amlogic,meson-s4-ir
> +      - items:
> +          - const: amlogic,sc2-ir
> +          - const: amlogic,meson-s4-ir
>        - items:
>            - const: amlogic,meson-gx-ir
>            - const: amlogic,meson-gxbb-ir
>=20
> ---
> base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> change-id: 20261221-sc2-ir-8926c7a39655
>=20
> Best regards,
> -- =20
> Mayank Raut <msingh2127@gmail.com>
>=20
>=20

--cOm+IE3XwjE9wXtX
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaymANAAKCRB4tDGHoIJi
0ppVAQD6rd3ymOtKwcG0OZfdX2h9HsfWCgiQV2Q0z634Im+jPAEAwMzV599PyP7B
qLSW4HcrZ3WGfQMCAzf1q/fuw2nlUg4=
=eExp
-----END PGP SIGNATURE-----

--cOm+IE3XwjE9wXtX--


--===============7667414531169554924==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic

--===============7667414531169554924==--

