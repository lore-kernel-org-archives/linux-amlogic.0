Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB46B606A32E
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 15:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fkX3pk8E;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=SM7BnXn/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:Subject:References:Cc:
	To:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J0eCrv6CM+fji1zrdnSYjbnYBgouU4OEX1RL1SJj2OU=; b=fkX3pk8EsmCVC1Uw1jE+KTeWUl
	xyx2G2GG03r5mY7GlmQzSq5i2zg6Lcvx+onBd2LAaQPg3b6i7ZGk7SSz0gZPAj0HMmBPECOhnl2Su
	xHFajICfjpos5ytNG2RSVqTrQE5asmrZlTL4KNbpv/lbViJw3qH9U7AZR9bNOe05f8z8/LCKBqV0x
	cYfaNjBQg3WktwX5/f1j75LzL6/N23ecn17x10etj4xDmAFvQOfvtRcwZObXXpabEbVxTfbyXw2kg
	+csewmaD8T+ojrzx+OCqdDb44M3cKYqmcVz78GnGFdSXlL6YY0zKKc/kQqVoSHPL47ob80tRVOVL3
	tUS2myNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmE7-0000000Bxbs-19Ur;
	Wed, 02 Dec 2026 15:26:35 +0000
Received: from mout.web.de ([212.227.17.12])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYmE3-0000000BxaZ-3zj1
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 15:26:33 +0000
DKIM2-Signature: i=1; m=1; t=1796225186;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:tTIhU7KLCYgRDnw1wXo9claNGq9i
   rWJ5AjiL7i0hwAjbwqVuFwyDdGhHtuua+pGGLMxhjCq4H2zKy0GPcMOixDBNdQKFoQTkE9uqP0t
   9fK7Q2C03MJpOrM59+jTrARrh9WVg0pxZVjX7YYVJXSH2lMw6w4PP/py4+zj7kLZHdcWft/FXL+
   SLAbJmt7u7sZZt3fsB6GeKZOletN2gtvPAtxV9HEtKJm9IvnEzH/cHW+7seCB39qnqbaBlEGMMA
   IVWo08zSD3pQPfjpqlkoDrhT6Dng0KnxkFA+HCI+TrsHMc5SvT7Lyi6RPWNdomXghVgq+hZOz33
   CCfA9An10hz5tw==;
Message-Instance: m=1;
 h=sha256:
   c3p2vPO71fg3JVHgNzFPrKOBWczXSjxUKI4epYbRt/k=:
   MSq5FkXYLY/HZM9HHSqGrbzFtLtQNPqsBtPcJUyvIvg=,
  sha512:
   Va5gPDkkLf6k7lm+wTX3UvKBKbAvr9Mk99xr2fnmnUe5fB7qpaAEW1hhIZRd3y1B24iKCDA35x2W3d4XvBDlpw==:
   t8O50bumnojCNBb6GWSdoV/73kwznBKe/yOpCwWrHziNN/2CMiI87VDgJTSxM+WWrKEZ0JCC6vu53lB5i/wtXQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1796225184; x=1796829984; i=markus.elfring@web.de;
	bh=j0AjBjigJoLZKhfSH4ZIKWRHg1I1qYhnVdAoleNCF1w=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=SM7BnXn/P3iWkf8fPDTw/agpwq4ZJO3TaFTWMsi3HhhHENuYLCUlyve+E+7szcE/
	 mCFAELU/SsrTtFqXPy9gNYIO/Wb1Uejr59yqMZatAAaMy5uX1UFut0zFEI5qfEHLR
	 mL1twQ553vx4gxwa/YJaHRBC95w8ZLxocLtrqf13knLqJ6HV64B/cFZmrHGnBBuel
	 NFBB1YSkgFQYIRhPLx2hmdZRuWkBOZNsjZdMBKM9XkYVB+JFzKhTofW1tOljUHeoL
	 H8mHiJ6PyEMsWYhrtFt5bKTNAtO36azRosJdXPMQl+NYeK9uYbvgQKjx3/UuijRwn
	 jMOi/PfuOLI2g4R8tw==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MOm0r-1xq9RY3hiZ-00ULPe; Wed, 02
 Dec 2026 16:26:24 +0100
Message-ID: <6bc81d48-8995-4dba-8521-f7d783f26d4a@web.de>
Date: Wed, 2 Dec 2026 16:26:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Jose Nieto <jnieto.alaber@gmail.com>, linux-crypto@vger.kernel.org,
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, Corentin Labbe <clabbe@baylibre.com>,
 "David S. Miller" <davem@davemloft.net>,
 Herbert Xu <herbert@gondor.apana.org.au>
Cc: LKML <linux-kernel@vger.kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>
References: <20261202101036.116145-15-jnieto.alaber@gmail.com>
Subject: Re: [PATCH v15 35/35] crypto: amlogic: keep the bus clock enabled
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261202101036.116145-15-jnieto.alaber@gmail.com>
X-Provags-ID: V03:K1:msW982crjeo+aCt64j5VBLGJonqZCoicdEnoU/bJZ7+Z9h8GVaj
 x8PPlHhCr9nIgASDDbOn3ImkYlwe4o1zs+lq71RwcX1hAcS5l+IIunX53ylsog7aNzgsgFH
 4DRncv8b2r1mLi44gCH13OGUL2WDEBr9LOsckuD2CVsSBapCuIk0lG3SlTU7LC8Zntn5uh6
 UGVqLKgfuF8H9AG6ed+bA==
UI-OutboundReport: notjunk:1;M01:P0:gr+EJAFB+98=;Kh8CrpT9eqb6kkyYWaTPLs9C+aM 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
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_072632_355184_C8576452 
X-CRM114-Status: UNSURE (   9.15  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

4oCmCj4gKysrIGIvZHJpdmVycy9jcnlwdG8vYW1sb2dpYy9hbWxvZ2ljLWd4bC5oCuKApgo+IEBA
IC0xMTMsNiArMTE2LDcgQEAgc3RydWN0IG1lc29uX3BkYXRhIHsKPiAgICovCj4gIHN0cnVjdCBt
ZXNvbl9kZXYgewo+ICAJdm9pZCBfX2lvbWVtICpiYXNlOwo+ICsJc3RydWN0IGNsayAqYnVzY2xr
Owo+ICAJc3RydWN0IGRldmljZSAqZGV2Owo+ICAJY29uc3Qgc3RydWN0IG1lc29uX3BkYXRhICpw
ZGF0YTsKPiAgCXN0cnVjdCBtZXNvbl9mbG93ICpjaGFubGlzdDsKCklzIGl0IHN0aWxsIHJlcXVp
cmVkIHRvIHN0b3JlIHRoZSBjbG9jayBwb2ludGVyIHdpdGhpbiB0aGUgZGF0YSBzdHJ1Y3R1cmU/
Cmh0dHBzOi8vZWxpeGlyLmJvb3RsaW4uY29tL2xpbnV4L3Y3LjQtcmMyL3NvdXJjZS9kcml2ZXJz
L2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLmgjTDgyLUwxMDIKCgrigKYKPiArKysgYi9kcml2
ZXJzL2NyeXB0by9hbWxvZ2ljL2FtbG9naWMtZ3hsLWNvcmUuYwrigKYKPiBAQCAtMjM2LDYgKzIz
NywxMyBAQCBzdGF0aWMgaW50IG1lc29uX2NyeXB0b19wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2
aWNlICpwZGV2KQo+ICAJaWYgKElTX0VSUihtYy0+YmFzZSkpCj4gIAkJcmV0dXJuIFBUUl9FUlIo
bWMtPmJhc2UpOwo+ICAKPiArCW1jLT5idXNjbGsgPSBkZXZtX2Nsa19nZXRfZW5hYmxlZCgmcGRl
di0+ZGV2LCBOVUxMKTsKPiArCWlmIChJU19FUlIobWMtPmJ1c2NsaykpIHsKPiArCQllcnIgPSBQ
VFJfRVJSKG1jLT5idXNjbGspOwo+ICsJCWRldl9lcnIoJnBkZXYtPmRldiwgIkNhbm5vdCBnZXQv
ZW5hYmxlIGNvcmUgY2xvY2sgZXJyPSVkXG4iLCBlcnIpOwo+ICsJCXJldHVybiBlcnI7Cj4gKwl9
Cj4gKwo+ICAJZXJyID0gbWVzb25fYWxsb2NhdGVfY2hhbmxpc3QobWMpOwrigKYKCldvdWxkIGEg
bG9jYWwgdmFyaWFibGUgYmVjb21lIHN1ZmZpY2llbnQgYWZ0ZXIgdGhlIHByb3Bvc2VkIHNvdXJj
ZSBjb2RlIHRyYW5zZm9ybWF0aW9uPwpodHRwczovL2VsaXhpci5ib290bGluLmNvbS9saW51eC92
Ny40LXJjMi9zb3VyY2UvZHJpdmVycy9jcnlwdG8vYW1sb2dpYy9hbWxvZ2ljLWd4bC1jb3JlLmMj
TDI0Ni1MMjUxCgpSZWdhcmRzLApNYXJrdXMKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9n
aWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
