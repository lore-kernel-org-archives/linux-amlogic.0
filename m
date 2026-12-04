Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E11606A322
	for <linux-amlogic@archiver.kernel.org>; Fri,  4 Dec 2026 08:30:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s5gz5Uh6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFJN0rMX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=d//D8ZF9TX924s/610WUK0JWwcJO/tmCUTgze9GF1Qs=; b=s5gz5Uh6jknobP3SRBCx15+e0D
	0y4I6rgOzry408zKHpa/He2C5ktbsKdFMh6Txr/HqxCYy20YvX9M15X+abEYK/d7Kcf/q8DeOufTB
	wTnjwdMCFENMy8+zt4orc0+jGojuUbqDc0h07JDnsx3yWVRVk0Wuvd52+qCRcqC6sOV1kK1dQnc8K
	IVIolIuqXB2GUmMTOPxxWPZj5IRx8WOCbFYWkx0DkMFB9g64+IsFGLu4ccoDmsPK7NpzlLYXK0Ieo
	/BG0OhotRrRT/vAh9YxQw/s9SpSvTLUKwQ13vO0sLyN99UBmrng2EM/hdYcDDRr+FyfNiVZwGD4M+
	Sl0Hvdqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOgv-0000000H8Gi-2Mxr;
	Fri, 04 Dec 2026 08:30:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZOgu-0000000H8G9-0hvV
	for linux-amlogic@lists.infradead.org;
	Fri, 04 Dec 2026 08:30:52 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 420EF626AF;
	Fri,  4 Dec 2026 08:30:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA32C1F00897;
	Fri,  4 Dec 2026 08:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373051;
	bh=akb0+T86IYAHfpSpzxNDgnvg/0oUfgNqzWCIOBwnddU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hFJN0rMXXs9e2GrDqAAUy56Pgwjegy1ql/CeYcB1ideJpy+BttR4rVn1Hpm3Dv+LY
	 xWxwTawAOMnVxbHU+4XawKTs5BQXCsLKs6L5XhPJVDj6di+eIaxDvXtzXrzjitfUcD
	 QqoxgQ7kyxkbkceeaI+5AQJWOeomqPrlKnn/qaoSfvQbD6qtzGOaAOgl80JN5eAAYQ
	 zpZvIklos38kN0YGAF585CcMYc7PROz2ZmDmU1JkD+CpR4Ho9M4fBRxMEUXlk3jRpA
	 pQuoIVCgsIFzvzJaYCW2Rn8v7AQIGG5rVYk6MioYZDbR5HK1jkVeMwaovHGDMNqI7B
	 Gyg4fylNtRgZg==
Message-ID: <sashiko-outbox-249396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/9] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
References: <20261204-meson-g12a-osd2-v4-0-ad356340dbd6@baylibre.com>
 <20261204-meson-g12a-osd2-v4-1-ad356340dbd6@baylibre.com>
Date: Fri, 04 Dec 2026 08:30:50 +0000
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
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiB2aXNp
YmxlIGNoZWNrIGJ5cGFzc2VzIE9TRDEgb2Zmc2V0IGFsaWdubWVudAogIHZhbGlkYXRpb24KLS0K
CmNvbW1pdCBhMjA2YTRlYjYzZjliMDA0NTdhYWMxOGYwMTVhZjg4OTBiYzQ1MGRlCkF1dGhvcjog
R3VpbGxhdW1lIExhIFJvcXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cgpkcm0vbWVzb246IGhv
bm9yIGZyYW1lYnVmZmVyIG9mZnNldHMgZm9yIHRoZSBwcmltYXJ5IHBsYW5lCgpUaGlzIGNvbW1p
dCBhZGRzIGZiLT5vZmZzZXRzWzBdIHRvIHRoZSBwcmltYXJ5IHBsYW5lIHNjYW5vdXQgYWRkcmVz
cyBhbmQKcmVqZWN0cyB1bmFsaWduZWQgc2Nhbm91dCBhZGRyZXNzZXMgaW4gbWVzb25fcGxhbmVf
YXRvbWljX2NoZWNrKCkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVz
b25fcGxhbmUuYyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9wbGFuZS5jCj4gaW5kZXgg
YzE3YWZlNjcxMmY5My4uMzBhZmVhZGM3ZTAxMCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2dwdS9k
cm0vbWVzb24vbWVzb25fcGxhbmUuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNv
bl9wbGFuZS5jCgpbIC4uLiBdCgo+IEBAIC05MiwxMSArOTcsMjMgQEAgc3RhdGljIGludCBtZXNv
bl9wbGFuZV9hdG9taWNfY2hlY2soc3RydWN0IGRybV9wbGFuZSAqcGxhbmUsCj4gIAkgKiAtIFVw
c2NhbGluZyB1cCB0byA1eCwgdmVydGljYWwgYW5kIGhvcml6b250YWwKPiAgCSAqIC0gRmluYWwg
Y29vcmRpbmF0ZXMgbXVzdCBtYXRjaCBjcnRjIHNpemUKPiAgCSAqLwo+IC0JcmV0dXJuIGRybV9h
dG9taWNfaGVscGVyX2NoZWNrX3BsYW5lX3N0YXRlKG5ld19wbGFuZV9zdGF0ZSwKPiAtCQkJCQkJ
ICAgY3J0Y19zdGF0ZSwKPiAtCQkJCQkJICAgRlJBQ18xNl8xNigxLCA1KSwKPiAtCQkJCQkJICAg
RFJNX1BMQU5FX05PX1NDQUxJTkcsCj4gLQkJCQkJCSAgIGZhbHNlLCB0cnVlKTsKPiArCXJldCA9
IGRybV9hdG9taWNfaGVscGVyX2NoZWNrX3BsYW5lX3N0YXRlKG5ld19wbGFuZV9zdGF0ZSwKPiAr
CQkJCQkJICBjcnRjX3N0YXRlLAo+ICsJCQkJCQkgIEZSQUNfMTZfMTYoMSwgNSksCj4gKwkJCQkJ
CSAgRFJNX1BMQU5FX05PX1NDQUxJTkcsCj4gKwkJCQkJCSAgZmFsc2UsIHRydWUpOwo+ICsJaWYg
KHJldCB8fCAhbmV3X3BsYW5lX3N0YXRlLT52aXNpYmxlKQo+ICsJCXJldHVybiByZXQ7Cj4gKwo+
ICsJaWYgKGZiLT5tb2RpZmllciAhPSBEUk1fRk9STUFUX01PRF9MSU5FQVIpCj4gKwkJYWxpZ25t
ZW50ID0gbWVzb25fdnB1X2lzX2NvbXBhdGlibGUobWVzb25fcGxhbmUtPnByaXYsCj4gKwkJCQkJ
CSAgICBWUFVfQ09NUEFUSUJMRV9HMTJBKSA/IDY0IDogMTY7Cj4gKwo+ICsJZ2VtID0gZHJtX2Zi
X2RtYV9nZXRfZ2VtX29iaihmYiwgMCk7Cj4gKwlpZiAoIUlTX0FMSUdORUQoZ2VtLT5kbWFfYWRk
ciArIGZiLT5vZmZzZXRzWzBdLCBhbGlnbm1lbnQpKQo+ICsJCXJldHVybiAtRUlOVkFMOwo+ICsK
PiArCXJldHVybiAwOwo+ICB9CgpbU2V2ZXJpdHk6IE1lZGl1bV0KQ2FuIHJldHVybmluZyBlYXJs
eSBvbiAhbmV3X3BsYW5lX3N0YXRlLT52aXNpYmxlIGJ5cGFzcyB0aGUgYWxpZ25tZW50IGNoZWNr
CndoaWxlIG1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoKSBzdGlsbCBwcm9ncmFtcyB0aGUgdW5h
bGlnbmVkIG9zZDFfYWRkcj8KCldoZW4gdXNlcnNwYWNlIGNvbW1pdHMgYW4gb2Zmc2NyZWVuIHBy
aW1hcnkgcGxhbmUgb24gYW4gYWN0aXZlIENSVEMgd2l0aCBhbgp1bmFsaWduZWQgZmItPm9mZnNl
dHNbMF0sIGRybV9hdG9taWNfaGVscGVyX2NoZWNrX3BsYW5lX3N0YXRlKCkgc2V0cwp2aXNpYmxl
IHRvIGZhbHNlIGFuZCByZXR1cm5zIDAuICBkcm1fYXRvbWljX2hlbHBlcl9jb21taXRfcGxhbmVz
KCkgc3RpbGwKY2FsbHMgbWVzb25fcGxhbmVfYXRvbWljX3VwZGF0ZSgpIHJlZ2FyZGxlc3Mgb2Yg
dmlzaWJsZS4KCm1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoKSBkb2VzIG5vdCBjaGVjayBuZXdf
c3RhdGUtPnZpc2libGUgYW5kIHN0aWxsCnNldHMgcHJpdi0+dml1Lm9zZDFfYWRkciBhbmQgZW5h
YmxlcyBPU0QxLiAgbWVzb25fY2FudmFzX2NvbmZpZygpIHRoZW4Kcm91bmRzIHVuYWxpZ25lZCBs
aW5lYXIgYWRkcmVzc2VzIHVwLCByZWFkaW5nIHVwIHRvIDcgYnl0ZXMgcGFzdCBhIHRpZ2h0bHkK
c2l6ZWQgR0VNIGJ1ZmZlciwgYW5kIEFGQkMgcmVjZWl2ZXMgYW4gdW5hbGlnbmVkIGhlYWRlciBh
ZGRyZXNzLgoKQ2hlY2tpbmcgYWxpZ25tZW50IHdoZW5ldmVyIGZiIGlzIHNldCwgb3IgZGlzYWJs
aW5nIE9TRDEgaW4KbWVzb25fcGxhbmVfYXRvbWljX3VwZGF0ZSgpIHdoZW4gIW5ld19zdGF0ZS0+
dmlzaWJsZSwgd291bGQgY2xvc2UgdGhpcyBnYXAuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcg
aHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA0LW1lc29uLWcxMmEtb3NkMi12
NC0wLWFkMzU2MzQwZGJkNkBiYXlsaWJyZS5jb20/cGFydD0xCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
