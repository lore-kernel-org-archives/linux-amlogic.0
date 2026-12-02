Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 916AA606A322
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xVyURYpC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xlgeq2Mg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EdQxFdFkX/kXesg6Obi80htc5+92FMjRuIidLH8gmkE=; b=xVyURYpCIyOX29hmk4BaO7EOIQ
	gOe/Tfg6njgNDwY4ROm2BxXbwIclVZSGT5XBrG3rKNmYokHJQBmByrtkcBp0EjT6fXwFcA+h0CQ72
	VkKptrDnFASa/8I6BwlBo4FHOQ5u3yfN/2kKGPeJSMnD0lKHYdAIjJXUGIJfzg+kZ3jzIDGT/DGot
	eFyHNjQiUYlylu3G7mkPfvH1CZx/IBQjAPC9idPJDtkRMD6f1eFVT2VyPkLALww8oFI0J/oC1jIIq
	9pJbY5RZrN8e0ze2gERhpeQrri/suKRZvRYM96/WEiM2DDJ6p73SHN9aqnLXuL4SoR1uE85DEGAQc
	6q3MOBXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhQl-0000000B8Lk-1a3P;
	Wed, 02 Dec 2026 10:19:19 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhQk-0000000B8L4-2SDO
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:19:18 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B8AF4600D4;
	Wed,  2 Dec 2026 10:19:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20961F0092A;
	Wed,  2 Dec 2026 10:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206757;
	bh=3CSvLMXnm3H5Oa4P8BO86d7hxWpg2Ao6krTfrEe+eyM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xlgeq2MgvGRK1bODC+uNVJHW58HbGvylIc7JhcwYHxtWQcmZGyqn4lAK1ChBRw2Dq
	 hiOLDEd2PfuwonP0NTEXSxJ/8/Z2zhm5WUZbmRes5jr64enl06xELEqqrZUQR2eHmj
	 YeBBnPdKDsaucVHO9EddnyQzjc97AUSEDQckfy3Afu1Plq/BOpjp1G50FqD8/1+R8e
	 K0OGUwlqPIo4ahOz1cC5pwKxec428p7DKFAgXZwrhEHkh5pR9JeNnwhxh8qJUtoztp
	 Qzhg3p/D1cv8DqUduTxDk3cqNe4CjOeO31tQjCsuYuTDZwZf7MuMfZEH12ILuw3V54
	 dYt+xSQTNbNJg==
Message-ID: <sashiko-outbox-245419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 01/35] dt-bindings: crypto: amlogic,gxl-crypto:
 correct clk and interrupt lines
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-2-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-2-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 10:19:16 +0000
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IGNyeXB0
bzogaW50ZXJydXB0cyBsaXN0ZWQgYmVmb3JlIGNsb2NrcyBpbgogIGd4bC1jcnlwdG8gc2NoZW1h
Ci0tCgpjb21taXQgOGNlOTVkZTE4ZmIzNmM3YTU1NzUzZGQzNDkxODU4NzA3ZmQyNDViOApBdXRo
b3I6IEFsZXhleSBSb21hbm92IDxyb21hbm92LmFsZXhleTIwMDBAZ21haWwuY29tPgoKZHQtYmlu
ZGluZ3M6IGNyeXB0bzogYW1sb2dpYyxneGwtY3J5cHRvOiBjb3JyZWN0IGNsayBhbmQgaW50ZXJy
dXB0IGxpbmVzCgpUaGlzIGNvbW1pdCByZW1vdmVzIHRoZSBjbG9jay1uYW1lcyBwcm9wZXJ0eSBh
bmQgc2Vjb25kIGludGVycnVwdCBlbnRyeQpmcm9tIHRoZSBBbWxvZ2ljIEdYTCBjcnlwdG8gYmlu
ZGluZyBzY2hlbWEgYW5kIHVwZGF0ZXMgdGhlIGV4YW1wbGUgY2xvY2sKdG8gQ0xLSURfQ0xLODEu
Cgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvY3J5cHRv
L2FtbG9naWMsZ3hsLWNyeXB0by55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL2NyeXB0by9hbWxvZ2ljLGd4bC1jcnlwdG8ueWFtbAo+IGluZGV4IDk0OGUxMWViZTRlZWIu
LmZkYzM5Nzk3YTJhOWMgMTAwNjQ0Cj4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL2NyeXB0by9hbWxvZ2ljLGd4bC1jcnlwdG8ueWFtbAo+ICsrKyBiL0RvY3VtZW50YXRp
b24vZGV2aWNldHJlZS9iaW5kaW5ncy9jcnlwdG8vYW1sb2dpYyxneGwtY3J5cHRvLnlhbWwKPiBA
QCAtMjAsMjAgKzIwLDE1IEBAIHByb3BlcnRpZXM6Cj4gICAgaW50ZXJydXB0czoKPiAgICAgIGl0
ZW1zOgo+ICAgICAgICAtIGRlc2NyaXB0aW9uOiBJbnRlcnJ1cHQgZm9yIGZsb3cgMAo+IC0gICAg
ICAtIGRlc2NyaXB0aW9uOiBJbnRlcnJ1cHQgZm9yIGZsb3cgMQo+ICAKPiAgICBjbG9ja3M6Cj4g
ICAgICBtYXhJdGVtczogMQo+ICAKPiAtICBjbG9jay1uYW1lczoKPiAtICAgIGNvbnN0OiBibGtt
dgo+IC0KPiAgcmVxdWlyZWQ6Cj4gICAgLSBjb21wYXRpYmxlCj4gICAgLSByZWcKPiAgICAtIGlu
dGVycnVwdHMKPiAgICAtIGNsb2Nrcwo+IC0gIC0gY2xvY2stbmFtZXMKPiAgCj4gIGFkZGl0aW9u
YWxQcm9wZXJ0aWVzOiBmYWxzZQo+ICAKPiBAQCAtNDYsNyArNDEsNiBAQCBleGFtcGxlczoKPiAg
ICAgIGNyeXB0bzogY3J5cHRvLWVuZ2luZUBjODgzZTAwMCB7Cj4gICAgICAgICAgY29tcGF0aWJs
ZSA9ICJhbWxvZ2ljLGd4bC1jcnlwdG8iOwo+ICAgICAgICAgIHJlZyA9IDwweGM4ODNlMDAwIDB4
MzY+Owo+IC0gICAgICAgIGludGVycnVwdHMgPSA8R0lDX1NQSSAxODggSVJRX1RZUEVfRURHRV9S
SVNJTkc+LCA8R0lDX1NQSSAxODkgSVJRX1RZUEVfRURHRV9SSVNJTkc+Owo+IC0gICAgICAgIGNs
b2NrcyA9IDwmY2xrYyBDTEtJRF9CTEtNVj47Cj4gLSAgICAgICAgY2xvY2stbmFtZXMgPSAiYmxr
bXYiOwo+ICsgICAgICAgIGludGVycnVwdHMgPSA8R0lDX1NQSSAxODggSVJRX1RZUEVfRURHRV9S
SVNJTkc+Owo+ICsgICAgICAgIGNsb2NrcyA9IDwmY2xrYyBDTEtJRF9DTEs4MT47Cj4gICAgICB9
OwoKW1NldmVyaXR5OiBMb3ddClNob3VsZCBjbG9ja3MgYmUgbGlzdGVkIGJlZm9yZSBpbnRlcnJ1
cHRzIGluIHRoZSBwcm9wZXJ0aWVzIGJsb2NrLCB0aGUKcmVxdWlyZWQgbGlzdCwgYW5kIHRoZSBl
eGFtcGxlIG5vZGUgdG8gZm9sbG93IHRoZSBzdGFuZGFyZCBEVCBiaW5kaW5nCnByb3BlcnR5IG9y
ZGVyaW5nIChjb21wYXRpYmxlLCByZWcsIGNsb2NrcywgaW50ZXJydXB0cyk/CgotLSAKU2FzaGlr
byBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAyMTAw
NzE0LjExNTQ2MC0xLWpuaWV0by5hbGFiZXJAZ21haWwuY29tP3BhcnQ9MQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
