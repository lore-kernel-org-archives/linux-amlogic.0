Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D40606A331
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Uu9DquvR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P4XiX0LF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Z7fK8fdDAqM+eEcC+ulg/Vhzwdh0LcjneLTP20yui0=; b=Uu9DquvRcOpKhRwyjyQTNG1Np+
	Z4UDaDRMPflY1tejt5fOtWoG2y643UHyD+pqNEy1U/11YtloGEyFpSQvpdQkaXD0AF2fsWWbpFnTp
	VUwEpC4mgwgbzr8zqnVSbOSzSZPT+xkLsfBlaT8UKf8IL16NNkduW9xxvjbFhSzs7uKkNTVFAoKhJ
	noS/fFFzSrD4IVG4JXlc2eAPMEp/sIoOQS7D7kRs+UeGD8RQKwVAyCmFlmhCTphZHbAFNNHTTD7lO
	th1X3mo3kF6G89ZjsA4GFRLuTkl3vhqOgE8M7zyOp6Yq4ipk129+oE6CuXiSNAddOKxK80Wi/IiCm
	0NKEznvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhma-0000000BCs3-1BAh;
	Wed, 02 Dec 2026 10:41:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhmZ-0000000BCrW-0wDl
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:41:51 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 97E71416F6;
	Wed,  2 Dec 2026 10:41:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9F321F00896;
	Wed,  2 Dec 2026 10:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208109;
	bh=UoMOkgi3TKnnDrPK3DhWjuvRpbzF0dANIFVO3Q11688=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P4XiX0LF6tjzhhtv8d1kVyLGCvPpPh0LyEOBclTU+stPJD+nHkHNlsVEdT92SgfYn
	 U7yR00NeB3l9j/IalHQjejBvb4RnO8tuIOmvxPseGI8CKXrH3HxSW+fZ3q5Z8+maUF
	 g51dlBR/jg4OsokuZrNd5zujkHxb9lzXU0IgMzgY+7xtYpzvpw3G/+TSzyK5QXQkQ2
	 5IMYjDfm/EflGjPMqqc+TVDoDFabHlch8AwuX86V8Dv+do25Nx4KXe1QqCmULa8ivv
	 xIjBuCATBJLD9TRFNc/t6luX8fT5aXnS1Nto+eZqMkAFFQhd0RZpNvRG8kGYtydjmN
	 WAS9m/3nOLWvA==
Message-ID: <sashiko-outbox-245492@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 11/35] crypto: amlogic - Process more than MAXDESCS
 descriptors
To: "Jose Nieto" <jnieto.alaber@gmail.com>, "Corentin Labbe" <clabbe@baylibre.com>, "Herbert
 Xu" <herbert@gondor.apana.org.au>, "David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, "Neil
 Armstrong" <neil.armstrong@linaro.org>, "Kevin Hilman" <khilman@baylibre.com>, "Jerome
 Brunet" <jbrunet@baylibre.com>, "Martin Blumenstingl" <martin.blumenstingl@googlemail.com>, "Rob
 Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>, "Conor
 Dooley" <conor+dt@kernel.org>, "Alexey Romanov" <romanov.alexey2000@gmail.com>
In-Reply-To: <20261202100714.115460-12-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202100714.115460-12-jnieto.alaber@gmail.com>
Date: Wed, 02 Dec 2026 10:41:47 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gY3J5cHRvOiBhbWxvZ2lj
OiBiYWQgRE1BIHN5bmMgYW5kIHNnX3ZpcnQoKSBvZmZzZXQgaW4KICBtZXNvbl9raWNrX2hhcmR3
YXJlKCkKLS0KCmNvbW1pdCA5ZWY1ZWNhY2Q1M2ViNzQ3M2Q1ZjZmYmU1OTg5MWUyMGRmZTRkYTZk
CkF1dGhvcjogQWxleGV5IFJvbWFub3YgPHJvbWFub3YuYWxleGV5MjAwMEBnbWFpbC5jb20+Cgpj
cnlwdG86IGFtbG9naWMgLSBQcm9jZXNzIG1vcmUgdGhhbiBNQVhERVNDUyBkZXNjcmlwdG9ycwoK
VGhpcyBjb21taXQgcmVmYWN0b3JzIHRoZSBBbWxvZ2ljIEdYTCBza2NpcGhlciBkcml2ZXIgdG8g
c3BsaXQgbGFyZ2UKcmVxdWVzdHMgYWNyb3NzIG11bHRpcGxlIGRlc2NyaXB0b3IgYmF0Y2hlcyBh
bmQgYWRkcyBhIHBsYXRmb3JtIGRhdGEKZmllbGQgZm9yIHRoZSBudW1iZXIgb2YgS0VZL0lWIHNl
dHVwIGRlc2NyaXB0b3JzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jcnlwdG8vYW1sb2dpYy9h
bWxvZ2ljLWd4bC1jaXBoZXIuYyBiL2RyaXZlcnMvY3J5cHRvL2FtbG9naWMvYW1sb2dpYy1neGwt
Y2lwaGVyLmMKPiBpbmRleCBjMTdjZTVjYzcwYTg3Li5jYjZiOTU5YmIxZjk2IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvY3J5cHRvL2FtbG9naWMvYW1sb2dpYy1neGwtY2lwaGVyLmMKPiArKysgYi9k
cml2ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWNpcGhlci5jCgpbIC4uLiBdCgo+IEBA
IC03Niw2ICs4MiwyMTMgQEAgc3RhdGljIGludCBtZXNvbl9jaXBoZXJfZG9fZmFsbGJhY2soc3Ry
dWN0IHNrY2lwaGVyX3JlcXVlc3QgKmFyZXEpCgpbIC4uLiBdCgo+ICtzdGF0aWMgYm9vbCBtZXNv
bl9zZXR1cF9kYXRhX2Rlc2NzKHN0cnVjdCBjaXBoZXJfY3R4ICpjdHgpCj4gK3sKClsgLi4uIF0K
Cj4gKwl0b2RvID0gbWluKGN0eC0+Y3J5cHRsZW4sIG1heGxlbik7Cj4gKwl0b2RvID0gbWluKHRv
ZG8sIGN0eC0+Y3J5cHRsZW4pOwo+ICsJdG9kbyA9IG1pbih0b2RvLCBzZ19kbWFfbGVuKGN0eC0+
c3JjX3NnKSAtIGN0eC0+c3JjX29mZnNldCk7Cj4gKwl0b2RvID0gbWluKHRvZG8sIHNnX2RtYV9s
ZW4oY3R4LT5kc3Rfc2cpIC0gY3R4LT5kc3Rfb2Zmc2V0KTsKPiArCj4gKwlkZXNjLT50X3NyYyA9
IGNwdV90b19sZTMyKHNnX2RtYV9hZGRyZXNzKGN0eC0+c3JjX3NnKSArIGN0eC0+c3JjX29mZnNl
dCk7Cj4gKwlkZXNjLT50X2RzdCA9IGNwdV90b19sZTMyKHNnX2RtYV9hZGRyZXNzKGN0eC0+ZHN0
X3NnKSArIGN0eC0+ZHN0X29mZnNldCk7Cj4gKwo+ICsJY3R4LT5jcnlwdGxlbiAtPSB0b2RvOwo+
ICsJY3R4LT5zcmNfb2Zmc2V0ICs9IHRvZG87Cj4gKwljdHgtPmRzdF9vZmZzZXQgKz0gdG9kbzsK
ClsgLi4uIF0KCj4gK30KPiArCj4gK3N0YXRpYyBpbnQgbWVzb25fa2lja19oYXJkd2FyZShzdHJ1
Y3QgY2lwaGVyX2N0eCAqY3R4KQo+ICt7Cj4gKwlzdHJ1Y3QgbWVzb25fY2lwaGVyX3JlcV9jdHgg
KnJjdHggPSBza2NpcGhlcl9yZXF1ZXN0X2N0eChjdHgtPmFyZXEpOwo+ICsJc3RydWN0IGNyeXB0
b19za2NpcGhlciAqdGZtID0gY3J5cHRvX3NrY2lwaGVyX3JlcXRmbShjdHgtPmFyZXEpOwo+ICsJ
c3RydWN0IG1lc29uX2NpcGhlcl90Zm1fY3R4ICpvcCA9IGNyeXB0b19za2NpcGhlcl9jdHgodGZt
KTsKPiArCXN0cnVjdCBza2NpcGhlcl9hbGcgKmFsZyA9IGNyeXB0b19za2NpcGhlcl9hbGcodGZt
KTsKPiArCXN0cnVjdCBtZXNvbl9hbGdfdGVtcGxhdGUgKmFsZ3QgPSBjb250YWluZXJfb2YoYWxn
LAo+ICsJCQkJCQkgICAgICAgc3RydWN0IG1lc29uX2FsZ190ZW1wbGF0ZSwKPiArCQkJCQkJICAg
ICAgIGFsZy5za2NpcGhlci5iYXNlKTsKPiArCXN0cnVjdCBtZXNvbl9kZXYgKm1jID0gb3AtPm1j
Owo+ICsJdW5zaWduZWQgaW50IGl2c2l6ZSA9IGNyeXB0b19za2NpcGhlcl9pdnNpemUodGZtKTsK
PiArCXVuc2lnbmVkIGludCBibG9ja21vZGUgPSBhbGd0LT5ibG9ja21vZGU7Cj4gKwllbnVtIGRt
YV9kYXRhX2RpcmVjdGlvbiBuZXdfaXZfZGlyOwo+ICsJc3RydWN0IHNjYXR0ZXJsaXN0ICpzZ19o
ZWFkOwo+ICsJdm9pZCAqbmV3X2l2Owo+ICsJaW50IGVycjsKPiArCj4gKwlpZiAoYmxvY2ttb2Rl
ID09IERFU0NfT1BNT0RFX0NCQykgewo+ICsJCXN0cnVjdCBzY2F0dGVybGlzdCAqc2dfY3VycmVu
dDsKPiArCQl1bnNpZ25lZCBpbnQgb2Zmc2V0Owo+ICsKPiArCQlpZiAocmN0eC0+b3BfZGlyID09
IE1FU09OX0VOQ1JZUFQpIHsKPiArCQkJc2dfY3VycmVudCA9IGN0eC0+ZHN0X3NnOwo+ICsJCQlz
Z19oZWFkID0gY3R4LT5hcmVxLT5kc3Q7Cj4gKwkJCW9mZnNldCA9IGN0eC0+ZHN0X29mZnNldDsK
PiArCQkJbmV3X2l2X2RpciA9IERNQV9GUk9NX0RFVklDRTsKPiArCQl9IGVsc2Ugewo+ICsJCQlz
Z19jdXJyZW50ID0gY3R4LT5zcmNfc2c7Cj4gKwkJCXNnX2hlYWQgPSBjdHgtPmFyZXEtPnNyYzsK
PiArCQkJb2Zmc2V0ID0gY3R4LT5zcmNfb2Zmc2V0Owo+ICsJCQluZXdfaXZfZGlyID0gRE1BX1RP
X0RFVklDRTsKPiArCQl9Cj4gKwo+ICsJCWlmIChjdHgtPmFyZXEtPnNyYyA9PSBjdHgtPmFyZXEt
PmRzdCkKPiArCQkJbmV3X2l2X2RpciA9IERNQV9CSURJUkVDVElPTkFMOwo+ICsKPiArCQlvZmZz
ZXQgLT0gaXZzaXplOwo+ICsJCW5ld19pdiA9IHNnX3ZpcnQoc2dfY3VycmVudCkgKyBvZmZzZXQ7
Cj4gKwl9Cj4gKwo+ICsJaWYgKGJsb2NrbW9kZSA9PSBERVNDX09QTU9ERV9DQkMgJiYKPiArCSAg
ICByY3R4LT5vcF9kaXIgPT0gTUVTT05fREVDUllQVCkgewo+ICsJCWRtYV9zeW5jX3NnX2Zvcl9j
cHUobWMtPmRldiwgc2dfaGVhZCwKPiArCQkJCSAgICBzZ19uZW50cyhzZ19oZWFkKSwgbmV3X2l2
X2Rpcik7Cj4gKwkJbWVtY3B5KGN0eC0+YXJlcS0+aXYsIG5ld19pdiwgaXZzaXplKTsKPiArCX0K
PiArCj4gKwlyZWluaXRfY29tcGxldGlvbigmbWMtPmNoYW5saXN0W3JjdHgtPmZsb3ddLmNvbXBs
ZXRlKTsKPiArCW1lc29uX2RtYV9zdGFydChtYywgcmN0eC0+Zmxvdyk7Cj4gKwllcnIgPSB3YWl0
X2Zvcl9jb21wbGV0aW9uX2ludGVycnVwdGlibGVfdGltZW91dCgmbWMtPmNoYW5saXN0W3JjdHgt
PmZsb3ddLmNvbXBsZXRlLAo+ICsJCQkJCQkJbXNlY3NfdG9famlmZmllcyg1MDApKTsKPiArCWlm
IChlcnIgPT0gMCkgewo+ICsJCWRldl9lcnIobWMtPmRldiwgIkRNQSB0aW1lb3V0IGZvciBmbG93
ICVkXG4iLCByY3R4LT5mbG93KTsKPiArCQlyZXR1cm4gLUVJTlZBTDsKPiArCX0gZWxzZSBpZiAo
ZXJyIDwgMCkgewo+ICsJCWRldl9lcnIobWMtPmRldiwgIldhaXRpbmcgZm9yIERNQSBjb21wbGV0
aW9uIGlzIGZhaWxlZCAoJWQpXG4iLCBlcnIpOwo+ICsJCXJldHVybiBlcnI7Cj4gKwl9Cj4gKwo+
ICsJaWYgKGJsb2NrbW9kZSA9PSBERVNDX09QTU9ERV9DQkMgJiYKPiArCSAgICByY3R4LT5vcF9k
aXIgPT0gTUVTT05fRU5DUllQVCkgewo+ICsJCWRtYV9zeW5jX3NnX2Zvcl9jcHUobWMtPmRldiwg
c2dfaGVhZCwKPiArCQkJCSAgICBzZ19uZW50cyhzZ19oZWFkKSwgbmV3X2l2X2Rpcik7Cj4gKwkJ
bWVtY3B5KGN0eC0+YXJlcS0+aXYsIG5ld19pdiwgaXZzaXplKTsKPiArCX0KCltTZXZlcml0eTog
TWVkaXVtXQpEb2VzIG1lc29uX2tpY2tfaGFyZHdhcmUoKSB2aW9sYXRlIHRoZSBETUEgQVBJIG93
bmVyc2hpcCBydWxlcyBhbmQgcGVyZm9ybQpxdWFkcmF0aWMgY2FjaGUgc3luY3Mgb24gbXVsdGkt
YmF0Y2ggQ0JDIHJlcXVlc3RzPwoKT24gZXZlcnkgYmF0Y2gsIGRtYV9zeW5jX3NnX2Zvcl9jcHUo
KSB3YWxrcyBhbmQgc3luY3MgdGhlIGVudGlyZQpzY2F0dGVybGlzdCBmcm9tIHNnX2hlYWQganVz
dCB0byByZWFkIHRoZSAxNi1ieXRlIElWLCB3aXRob3V0IGNhbGxpbmcKZG1hX3N5bmNfc2dfZm9y
X2RldmljZSgpIGJlZm9yZSBtZXNvbl9kbWFfc3RhcnQoKSBvbiB0aGUgY3VycmVudCBkZWNyeXB0
CmJhdGNoIG9yIHN1YnNlcXVlbnQgZW5jcnlwdCBiYXRjaGVzLgoKT24gTUVTT05fREVDUllQVCwg
Y29weWluZyBuZXdfaXYgaW50byBjdHgtPmFyZXEtPml2IGJlZm9yZQptZXNvbl9kbWFfc3RhcnQo
KSBhbHNvIGNsb2JiZXJzIHRoZSBjYWxsZXIncyBJViBpZgp3YWl0X2Zvcl9jb21wbGV0aW9uX2lu
dGVycnVwdGlibGVfdGltZW91dCgpIHRpbWVzIG91dCBvciBpcyBpbnRlcnJ1cHRlZC4KSW4gYWRk
aXRpb24sIGN0eC0+c3JjX29mZnNldCBhbmQgY3R4LT5kc3Rfb2Zmc2V0IGFyZSBib3VuZGVkIGJ5
CnNnX2RtYV9sZW4oKSBpbiBtZXNvbl9zZXR1cF9kYXRhX2Rlc2NzKCksIHNvIGluZGV4aW5nIHNn
X3ZpcnQoc2dfY3VycmVudCkKYnkgb2Zmc2V0IGNhbiByZWFkIHBhc3Qgc2dfY3VycmVudC0+bGVu
Z3RoIGlmIGRtYV9tYXBfc2coKSBjb2FsZXNjZXMKc2VnbWVudHMuCgotLSAKU2FzaGlrbyBBSSBy
ZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjAyMTAwNzE0LjEx
NTQ2MC0xLWpuaWV0by5hbGFiZXJAZ21haWwuY29tP3BhcnQ9MTEKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0
CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
