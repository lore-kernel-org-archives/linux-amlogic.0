Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A62606A322
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 20:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m4PvmHT1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MapeSKxZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q5ettqKeVxIOVBVvBouJ2lynKgGCWYYKsKUmCvbjg7I=; b=m4PvmHT1bfP3dyaV08i2k7Mqe1
	5qQuzcZVyMFnPBWTyUyCxj+/XLU44RwNocI2Vi8hpYQyBWyklq0BU+a/OWKq3TvwkeLFqL3ycaJ75
	S1iByrNlmplDyESIW01kqKmccwxu7mEleTemZxlx0CcuysvfZ2NjQrUYnCcpDuuAoojgfV7CZ6oPF
	jjIsR10NSJdI1b0K5Se+NbwgnB0SJ1kqXheK0Ad5B9yVDkvTXfn1BFCrOoh33/4QvZ5oYIQ9OAvyN
	J3oqrr9FWfHGTLmuxadFk6ziXarPBpJB8tza3pYYCUaJmvdX/J7NGkd1Ba++sncL13tG35oO0I6Xf
	k2CcihEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDcJ-0000000FwyI-04Kd;
	Thu, 03 Dec 2026 20:41:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZDcH-0000000Fwxl-06jL
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 20:41:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5D22660245;
	Thu,  3 Dec 2026 20:41:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E361F1F000CE;
	Thu,  3 Dec 2026 20:41:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796330480;
	bh=RlhD15kZ3/mnY+/Ynr0I0Ys+s3P0RROuZepzWYnheCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MapeSKxZERxR5UvmGuUDysPad2YwduPW2aqU9arLWMgZtHvU0WYQlvV1PYDrRsFHp
	 +G5bXNRqyFk+gXUMjgMlWw5bZZfG05svzGYGxZJr8U8kozmde2cw9bWRlCoGfj5p43
	 pGxX3vmSpxntW0Y0qPAvuHtaTshD5svIbS/uSCJobJ6ixV4grAmjDP6DN/O381cZbz
	 U7yxhqILqVPDaY4P85n6isRAqhf/yVhwH9ZqMo4tBWj8TFMXivzynXw5wSrA7lAIkp
	 XKBGFF16MXD0BXZz5tFD70nNbDzHSXSuzhX+WRkmbvXEvPD6vcRm2JxlD8plftIBtR
	 mfz/yFY/b2Lpw==
Message-ID: <sashiko-outbox-248645@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 8/9] drm/meson: clear pending primary updates while
 disabled
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
 <20261203-meson-g12a-osd2-v3-8-2cf76729b5d5@baylibre.com>
Date: Thu, 03 Dec 2026 20:41:19 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gZHJtL21lc29uOiBzdGFs
ZSBvc2RbMF0uY29tbWl0IHJhY2UgcmVtYWlucyBhZnRlcgogIG1lc29uX2NydGNfYXRvbWljX2Zs
dXNoKCkKLS0KCmNvbW1pdCBhNmMwYzkxZWUwN2RiYTQ1NTIwZTViNmE4YTVhOGFlYTNlN2QwZmQ2
CkF1dGhvcjogR3VpbGxhdW1lIExhIFJvcXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cgpkcm0v
bWVzb246IGNsZWFyIHBlbmRpbmcgcHJpbWFyeSB1cGRhdGVzIHdoaWxlIGRpc2FibGVkCgpUaGlz
IGNvbW1pdCBtb3ZlcyBjbGVhcmluZyBwcml2LT52aXUub3NkWzBdLmNvbW1pdCBpbiBtZXNvbl9j
cnRjX2lycSgpIG91dHNpZGUKdGhlIGVuYWJsZWQgY2hlY2sgc28gcGVuZGluZyBwcmltYXJ5IHBs
YW5lIHVwZGF0ZXMgYXJlIGNsZWFyZWQgb24gdnN5bmMgZXZlbgp3aGVuIE9TRDEgaXMgZGlzYWJs
ZWQuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fY3J0Yy5jIGIv
ZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2NydGMuYwo+IGluZGV4IDcwYWNiMDM0YjgxMjUu
LjE5NDEyZDBkNzQzMjggMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29u
X2NydGMuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9jcnRjLmMKPiBAQCAt
NDAwLDkgKzQwMCw4IEBAIHZvaWQgbWVzb25fY3J0Y19pcnEoc3RydWN0IG1lc29uX2RybSAqcHJp
dikKPiAgCQkJcHJpdi0+YWZiY2Qub3BzLT5lbmFibGUocHJpdik7Cj4gIAkJCW1lc29uX2NydGMt
PnZzeW5jX2ZvcmNlZCA9IHRydWU7Cj4gIAkJfQo+IC0KPiAtCQlwcml2LT52aXUub3NkWzBdLmNv
bW1pdCA9IGZhbHNlOwo+ICAJfQo+ICsJcHJpdi0+dml1Lm9zZFswXS5jb21taXQgPSBmYWxzZTsK
PiAgCj4gIAlzcGluX3VubG9ja19pcnFyZXN0b3JlKCZwcml2LT5kcm0tPmV2ZW50X2xvY2ssIGZs
YWdzKTsKCltTZXZlcml0eTogTWVkaXVtXQpDYW4gcHJpdi0+dml1Lm9zZFswXS5jb21taXQgc3Rp
bGwgcmVtYWluIHNldCB3aGVuIE9TRDEgaXMgcmUtZW5hYmxlZD8KCm1lc29uX2NydGNfYXRvbWlj
X2JlZ2luKCkgYXJtcyBtZXNvbl9jcnRjLT5ldmVudCBiZWZvcmUgYXRvbWljX2ZsdXNoKCksIGFu
ZAptZXNvbl9jcnRjX2F0b21pY19mbHVzaCgpIHN0aWxsIHNldHMgcHJpdi0+dml1Lm9zZFswXS5j
b21taXQgPSB0cnVlIGV2ZW4gd2hlbgpPU0QxIGlzIGRpc2FibGVkLiAgSWYgYSB2c3luYyBJUlEg
cnVucyBiZXR3ZWVuIHRoZSB0d28gb24gYSBub25ibG9ja2luZwpjb21taXQsIGl0IGNsZWFycyB0
aGUgZmxhZyBhbmQgc2lnbmFscyBmbGlwX2RvbmUgYmVmb3JlIGF0b21pY19mbHVzaCgpOgoKQ1BV
MCAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBDUFUxICg8aGFyZGlycT4pCi8qIENv
bW1pdCAxOiBPU0QxIGRpc2FibGVkICovCm1lc29uX2NydGNfYXRvbWljX2JlZ2luKCkKICBtZXNv
bl9jcnRjLT5ldmVudCA9IHN0YXRlLT5ldmVudAogICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIG1lc29uX2NydGNfaXJxKCkKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgIG9zZFswXS5jb21taXQgPSBmYWxzZQogICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgZHJtX2NydGNfc2VuZF92YmxhbmtfZXZlbnQoKQogICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgLyogc2lnbmFscyBDb21taXQgMSBmbGlwX2RvbmUg
Ki8KbWVzb25fY3J0Y19hdG9taWNfZmx1c2goKQogIG9zZFswXS5jb21taXQgPSB0cnVlCmRybV9h
dG9taWNfaGVscGVyX2NvbW1pdF9od19kb25lKCkKCi8qIENvbW1pdCAyOiByZS1lbmFibGVzIE9T
RDEgKi8KZHJtX2NydGNfY29tbWl0X3dhaXQoKSAvKiBwYXNzZXMgKi8KbWVzb25fcGxhbmVfYXRv
bWljX3VwZGF0ZSgpCiAgb3NkWzBdLmVuYWJsZWQgPSB0cnVlCiAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgbWVzb25fY3J0Y19pcnEoKQogICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgLyogZW5hYmxlZCAmJiBjb21taXQgYXJlIHRydWUgKi8KICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIG1lc29uX2NydGNfZmx1c2hfb3NkKCkg
PC0tIGVhcmx5CgpCZWNhdXNlIENvbW1pdCAyIG9ubHkgd2FpdHMgb24gQ29tbWl0IDEncyBod19k
b25lIGFuZCBmbGlwX2RvbmUsCm1lc29uX3BsYW5lX2F0b21pY191cGRhdGUoKSBjYW4gcmUtZW5h
YmxlIE9TRDEgd2hpbGUgdGhlIHN0YWxlIGNvbW1pdCBmbGFnIGlzCnN0aWxsIHNldC4gIEEgdnN5
bmMgSVJRIGJlZm9yZSBDb21taXQgMidzIGF0b21pY19mbHVzaCgpIHRoZW4gbGF0Y2hlcyB0aGUg
bmV3CnJlZ2lzdGVyIGNhY2hlIHByZW1hdHVyZWx5LCBjYXVzaW5nIHRlYXJpbmcgb3IgZGVzeW5j
aHJvbml6ZWQgcGxhbmUgdXBkYXRlcy4KCkdhdGluZyBwcml2LT52aXUub3NkWzBdLmNvbW1pdCA9
IHRydWUgb24gcHJpdi0+dml1Lm9zZFswXS5lbmFibGVkIGluCm1lc29uX2NydGNfYXRvbWljX2Zs
dXNoKCksIGNsZWFyaW5nIGNvbW1pdCBpbiBtZXNvbl9wbGFuZV9hdG9taWNfZGlzYWJsZSgpLAph
bmQgYXJtaW5nIG1lc29uX2NydGMtPmV2ZW50IGluIG1lc29uX2NydGNfYXRvbWljX2ZsdXNoKCkg
dW5kZXIgZXZlbnRfbG9jawp3b3VsZCBwcmV2ZW50IHRoZSBzdGFsZSBmbGFnIGZyb20gc3Vydml2
aW5nIGFjcm9zcyBjb21taXRzLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2Fz
aGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwMy1tZXNvbi1nMTJhLW9zZDItdjMtMC0yY2Y3Njcy
OWI1ZDVAYmF5bGlicmUuY29tP3BhcnQ9OAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dp
Y0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwo=
