Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3546606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 11:24:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uKAU9YbI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SN+E/xMa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g48xN3qxqa81EtIXuWQeZdm6rnpnV8Hh/SXTN/lDw1U=; b=uKAU9YbI2egdJ4oXIiaxC2LY71
	vBmDXL6G84tAV6rkRBsdlEFjAYsbR6S83gPd5szoXeAb5d6HuFiCqXAhQmKtKUWPF9cKxeQPMBgFn
	kU5tfm01prXeIGSxmNDg3zq7Fz60tQ2y/zvF2nqWAuMrwUOZXgZi/C952fImQApDXQlmQaUozAEAm
	osBQMK/DxFwIli1Yvgsx2sKHNOvTzXFuEuJfuCfraShnlQw8G8ae9xeYefaoIJZJLVKqYll5vKWcO
	R84nexK4GMcpms2TcfYeOBdoQSYzz5MQzNhd/ez8WT4x4TYN0d6izgvFhEK4mlq4vDYeH42q0Nds5
	fu+5xdqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiRv-0000000BIVO-3hbA;
	Wed, 02 Dec 2026 11:24:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiRu-0000000BIUs-0rz9
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 11:24:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 83CF2405BB;
	Wed,  2 Dec 2026 11:24:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4F0C1F00899;
	Wed,  2 Dec 2026 11:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796210673;
	bh=BdlMIBONPRkonc3HXG/YrGRelsxvYE3cspNHFHdicL4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SN+E/xMamAUI5x3PL+cB86hEh9hsFSYZS+MVO1KbXPX5t25vz4GczdaF8hu0Q9U0s
	 GTSZJH1HpAjqLH3VsdhmmFfqamyFBzz4WyeXK1YlBqEbtPW+OXagFYKJ5xde2qMAM0
	 YZjh0do9970oyLa+Sh6VvX2MwVyNc5hBhXpJ9ZGeV0NgJkBhz27d1IWY4zjjmGxyVT
	 3r4ifzo4s92Kb0bMmruy5zSToUG07/oXh6xnHH4+DV8AMxQV+xysLKLWhlWjEEppaC
	 6+5MFdQJkuqXwGWFwO/+D/s/5VNG9M4N9UHWHf8SlRrcZ3J7OQPf/xqt9DwJSkwohu
	 9uftX3mf9t7yA==
Message-ID: <sashiko-outbox-245591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 30/35] crypto: amlogic: fix hasher request
 completion and DMA context
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>
In-Reply-To: <20261202101036.116145-10-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-10-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 11:24:32 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGNyeXB0bzogYW1sb2dpYzog
d3Jvbmcgc3JjL25ieXRlcyBjaGVja3MgaW4KICBtZXNvbl9oYXNoZXJfcmVxX21hcCgpCi0tCgpj
b21taXQgMDY4NjdkYmJkOWRkNGY2YmE4OWI2NWY1MzY4YmM2OTA3MmJkZTc0MApBdXRob3I6IEpv
c2UgTmlldG8gPGpuaWV0by5hbGFiZXJAZ21haWwuY29tPgoKY3J5cHRvOiBhbWxvZ2ljOiBmaXgg
aGFzaGVyIHJlcXVlc3QgY29tcGxldGlvbiBhbmQgRE1BIGNvbnRleHQKClRoaXMgY29tbWl0IHVw
ZGF0ZXMgdGhlIGhhcmR3YXJlIGhhc2hlciB0byB1c2UgYWhhc2hfcmVxdWVzdF9jdHhfZG1hKCks
CnJldHVybiAwIGZyb20gbWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0KCkgYWZ0ZXIgZmluYWxp
emluZyB0aGUgcmVxdWVzdCwKdW5tYXAgdGhlIHBhcnRpYWwgYnVmZmVyIG9uIGVycm9yLCBhbmQg
Y2hlY2sgcmVxLT5zcmMgYmVmb3JlIERNQSBtYXBwaW5nLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9jcnlwdG8vYW1sb2dpYy9hbWxvZ2ljLWd4bC1oYXNoZXIuYyBiL2RyaXZlcnMvY3J5cHRvL2Ft
bG9naWMvYW1sb2dpYy1neGwtaGFzaGVyLmMKPiBpbmRleCA3MTBkZDQxM2JkNTEzLi5jODIxNmRl
MjA3ODQ2IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY3J5cHRvL2FtbG9naWMvYW1sb2dpYy1neGwt
aGFzaGVyLmMKPiArKysgYi9kcml2ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWhhc2hl
ci5jClsgLi4uIF0KPiBAQCAtNzcsNyArNzcsNyBAQCBzdGF0aWMgaW50IG1lc29uX2hhc2hlcl9y
ZXFfbWFwKHN0cnVjdCBhaGFzaF9yZXF1ZXN0ICpyZXEpCj4gIAlzdHJ1Y3QgbWVzb25fZGV2ICpt
YyA9IHRjdHgtPm1jOwo+ICAJaW50IHJldDsKPiAgCj4gLQlpZiAoIXJlcS0+bmJ5dGVzKQo+ICsJ
aWYgKCFyZXEtPm5ieXRlcyB8fCAhcmVxLT5zcmMpCj4gIAkJcmV0dXJuIDA7Cj4gIAo+ICAJcmV0
ID0gZG1hX21hcF9zZyhtYy0+ZGV2LCByZXEtPnNyYywgc2dfbmVudHMocmVxLT5zcmMpLCBETUFf
VE9fREVWSUNFKTsKPiBAQCAtOTUsNyArOTUsNyBAQCBzdGF0aWMgdm9pZCBtZXNvbl9oYXNoZXJf
cmVxX3VubWFwKHN0cnVjdCBhaGFzaF9yZXF1ZXN0ICpyZXEpCj4gIAlzdHJ1Y3QgbWVzb25faGFz
aGVyX3RmbV9jdHggKnRjdHggPSBjcnlwdG9fYWhhc2hfY3R4X2RtYSh0Zm0pOwo+ICAJc3RydWN0
IG1lc29uX2RldiAqbWMgPSB0Y3R4LT5tYzsKPiAgCj4gLQlpZiAoIXJlcS0+bmJ5dGVzKQo+ICsJ
aWYgKCFyZXEtPm5ieXRlcyB8fCAhcmVxLT5zcmMpCj4gIAkJcmV0dXJuOwo+ICAKPiAgCWRtYV91
bm1hcF9zZyhtYy0+ZGV2LCByZXEtPnNyYywgc2dfbmVudHMocmVxLT5zcmMpLCBETUFfVE9fREVW
SUNFKTsKCltTZXZlcml0eTogSGlnaF0KQ2FuIHJldHVybmluZyAwIGZyb20gbWVzb25faGFzaGVy
X3JlcV9tYXAoKSB3aGVuIHJlcS0+c3JjIGlzIE5VTEwgd2hpbGUKY3R4Lm5ieXRlcyA+IDAgY2F1
c2UgbWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0KCkgdG8gc3BpbiBmb3JldmVyIGluIHRoZQpj
cnlwdG9fZW5naW5lIHdvcmtlcj8KCldoZW4gcmVxLT5uYnl0ZXMgPT0gMCwgIXJlcS0+bmJ5dGVz
IGFscmVhZHkgcmV0dXJucyAwLCBzbyBjaGVja2luZwohcmVxLT5zcmMgb25seSBjaGFuZ2VzIGJl
aGF2aW9yIHdoZW4gcmVxLT5uYnl0ZXMgPiAwIGFuZCByZXEtPnNyYyBpcyBOVUxMLgpJbiB0aGF0
IGNhc2UgbWVzb25faGFzaGVyX2RvX29uZV9yZXF1ZXN0KCkgZW50ZXJzIGl0cyBsb29wIHdpdGgK
Y3R4Lm5ieXRlcyA+IDAgYW5kIGN0eC5zcmNfc2cgPT0gTlVMTCwgd2hlcmUgbGVuIGlzIDAsIGN0
eC50b2RvIHN0YXlzIDAsCmN0eC5uYnl0ZXMgaXMgbmV2ZXIgZGVjcmVtZW50ZWQsIGFuZCAiaWYg
KCFjdHgudG9kbyAmJiBjdHgubmJ5dGVzKQpjb250aW51ZTsiIGxvb3BzIGluZmluaXRlbHk6Cgpk
cml2ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWhhc2hlci5jOm1lc29uX2hhc2hlcl9k
b19vbmVfcmVxdWVzdCgpIHsKCS4uLgoJc3RydWN0IGhhc2hlcl9jdHggY3R4ID0gewoJCS50bG9m
ZnNldCA9IDAsCgkJLnNyY19vZmZzZXQgPSAwLAoJCS5uYnl0ZXMgPSAocmN0eC0+ZmluYWxfcmVx
ICYmICFyY3R4LT5kaWdlc3RfcmVxKSA/IDAgOiByZXEtPm5ieXRlcywKCQkuc3JjX3NnID0gcmVx
LT5zcmMsCgkJLmFyZXEgPSBhcmVxLAoJfTsKCS4uLgoJZm9yICg7OykgewoJCXVuc2lnbmVkIGlu
dCBsZW4gPSBjdHguc3JjX3NnID8KCQkJbWluKHNnX2RtYV9sZW4oY3R4LnNyY19zZykgLSBjdHgu
c3JjX29mZnNldCwgY3R4Lm5ieXRlcykgOiAwOwoJCS4uLgoJCWlmICghY3R4LnRvZG8gJiYgY3R4
Lm5ieXRlcykKCQkJY29udGludWU7CgkuLi4KfQoKQWxzbywgZm9yIGEgcHVyZSBmaW5hbCByZXF1
ZXN0IChyY3R4LT5maW5hbF9yZXEgJiYgIXJjdHgtPmRpZ2VzdF9yZXEpLApjdHgubmJ5dGVzIGlz
IGZvcmNlZCB0byAwLCBidXQgbWVzb25faGFzaGVyX3JlcV9tYXAoKSBhbmQKbWVzb25faGFzaGVy
X3JlcV91bm1hcCgpIHN0aWxsIGNoZWNrIHJlcS0+bmJ5dGVzIGFuZCBjdHguc3JjX3NnIGlzIHN0
aWxsCnNldCB0byByZXEtPnNyYy4gIFdoZW4gY3J5cHRvX2FoYXNoX2ZpbnVwKCkgcnVucyB2aWEg
YWhhc2hfZGVmX2ZpbnVwKCksCmFoYXNoX2RlZl9maW51cF9maW5pc2gxKCkgY2FsbHMgbWVzb25f
c2hhX2ZpbmFsKCkgd2l0aG91dCBjbGVhcmluZwpyZXEtPm5ieXRlcyBvciByZXEtPnNyYywgcmVk
dW5kYW50bHkgRE1BLW1hcHBpbmcgYW5kIHVubWFwcGluZyByZXEtPnNyYzsKd2hlbiBjcnlwdG9f
YWhhc2hfZmluYWwoKSBpcyBjYWxsZWQgYWZ0ZXIgY3J5cHRvX2FoYXNoX3VwZGF0ZSgpLApyZXEt
Pm5ieXRlcyBpcyAwIHdoaWxlIHJlcS0+c3JjIHN0aWxsIHBvaW50cyB0byB0aGUgYWxyZWFkeS11
bm1hcHBlZCAob3IKZnJlZWQpIHNjYXR0ZXJsaXN0LCB3aGljaCB0aGUgbG9vcCB0aGVuIGFjY2Vz
c2VzIHZpYSBzZ19kbWFfbGVuKCkgYW5kCnNnX25leHQoKS4KClNob3VsZCBtZXNvbl9oYXNoZXJf
ZG9fb25lX3JlcXVlc3QoKSBpZ25vcmUgcmVxLT5zcmMgd2hlbmV2ZXIgY3R4Lm5ieXRlcwppcyAw
IChmb3IgZXhhbXBsZSwgYnkgcGFzc2luZyBjdHgubmJ5dGVzIGludG8gbWVzb25faGFzaGVyX3Jl
cV9tYXAoKSAvCm1lc29uX2hhc2hlcl9yZXFfdW5tYXAoKSBhbmQgaW5pdGlhbGl6aW5nIGN0eC5z
cmNfc2cgdG8gTlVMTCB3aGVuCmN0eC5uYnl0ZXMgPT0gMCksIGFuZCByZWplY3QgcmVxdWVzdHMg
d2hlcmUgY3R4Lm5ieXRlcyA+IDAgJiYgIXJlcS0+c3JjCndpdGggLUVJTlZBTD8KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDIx
MDA3MTQuMTE1NDYwLTEtam5pZXRvLmFsYWJlckBnbWFpbC5jb20/cGFydD0zMAoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWls
aW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
