Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5E2606A697
	for <linux-amlogic@archiver.kernel.org>; Mon,  7 Dec 2026 17:32:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ipJYc4G/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Crom+ehF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JfJZqx2mY//7xTWfvrPvOffQq+1u3/XfpKSR5/v56G0=; b=ipJYc4G/4iD9CuZJghvtPZ2Zeo
	O3roXtqmoWB/8JmGR6JBjS8P37Akv72qRoqAV4IvL3k0vLk1eULPfrMXhNegxfJS7Lymz9QoZ0Ps2
	za0AwcA4Nv9yKnXSP/8sDBQHu/ZLhzYm81G/6km6FVHm6qBDcFQWI56GQyTDJbCIFR/uunwSunwlD
	PWxXmCZ7AlvbO2gMZofpa0ZL0C5SmONrYnQnVZTM7I+r+0b0XQ70j964I6nWaHagDNCh8uE9JlJIl
	AUVigp3eqF1L1qfE031gvWP7tz1hBcxfnCIKNNLivtNy0aAcvWQWRFS+2oTZwq9Qv84k/2j1qSR0j
	3v7q2neA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacZe-00000006hMd-2TEz;
	Mon, 07 Dec 2026 17:32:26 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacZd-00000006hMC-2kWk
	for linux-amlogic@lists.infradead.org;
	Mon, 07 Dec 2026 17:32:25 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 08F0441265;
	Mon,  7 Dec 2026 17:32:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2BC71F00936;
	Mon,  7 Dec 2026 17:32:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664744;
	bh=WsM4lX16gMHURZYRMVKIiDHv/vO/1FdCmmhJXIw7VCA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Crom+ehFfrSus7lqQbfKzcXdWziqS8lmhqyvgqP+u4gy4AkeWZTguOzcBVV0DN28p
	 Q+SHavq4EdJfcJwkO59zNcEJ2AHK3DxbD8Wyx1M0SqYCee8ZK2x1ch5eSVhESyrryp
	 mpVHycDw+ZXKvtZalDHJ3b9mEg0Qx1QYH3RfUPsA1oelH8b+namJoBxHJmjIA5/HP5
	 Api6WOACp3TpcZutFhyh0uyZIf/qcArW+ZFZSZLYqEP3JkKRoqQXMVaQPRlbhfl68r
	 VU2bOrreBQ73rYV4DJfbnhNshIegTjgOEMm9kYrtETY6JXbQ2Bzi0aqQAuPatDNDVf
	 7iwfStufaZ7ZA==
Message-ID: <sashiko-outbox-254617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/11] drm/meson: honor framebuffer offsets for the
 primary plane
To: "Guillaume La Roque" <glaroque@baylibre.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
 <20261207-meson-g12a-osd2-v5-1-b51b88720aa7@baylibre.com>
Date: Mon, 07 Dec 2026 17:32:24 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHJtL21lc29uOiB1bmRvY3Vt
ZW50ZWQgY29yZSBkcm1fZ2VtX2ZiX3ByZXBhcmUoKSBBUEkgYnVuZGxlZCBpbgogIGRyaXZlciBm
aXgKLS0KCmNvbW1pdCBkMGMzNTEzMjZhZTEyYzdiOGRhMzMzZDViYjA5YjFjYzIzYWU0MzhkCkF1
dGhvcjogR3VpbGxhdW1lIExhIFJvcXVlIDxnbGFyb3F1ZUBiYXlsaWJyZS5jb20+Cgpkcm0vbWVz
b246IGhvbm9yIGZyYW1lYnVmZmVyIG9mZnNldHMgZm9yIHRoZSBwcmltYXJ5IHBsYW5lCgpUaGlz
IGNvbW1pdCBhZGRzIGZyYW1lYnVmZmVyIG9mZnNldCBoYW5kbGluZyBhbmQgYWxpZ25tZW50IGNo
ZWNrcyBmb3IgdGhlCk1lc29uIHByaW1hcnkgcGxhbmUsIHZhbGlkYXRlcyBBRkJDIGJ1ZmZlciBi
b3VuZHMgYmVmb3JlIHJlZ2lzdGVyaW5nIHRoZQpmcmFtZWJ1ZmZlciwgYW5kIHByb2dyYW1zIHRo
ZSBzdXBlcmJsb2NrLWFsaWduZWQgaGVpZ2h0IG9uIEcxMkEuCgo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2dwdS9kcm0vZHJtX2dlbV9mcmFtZWJ1ZmZlcl9oZWxwZXIuYyBiL2RyaXZlcnMvZ3B1L2Ry
bS9kcm1fZ2VtX2ZyYW1lYnVmZmVyX2hlbHBlci5jCj4gaW5kZXggODg4MDhlOTcyY2MxNS4uNDQ2
OGRlM2E5NDYwNCAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vZHJtX2dlbV9mcmFtZWJ1
ZmZlcl9oZWxwZXIuYwo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9kcm1fZ2VtX2ZyYW1lYnVmZmVy
X2hlbHBlci5jCgpbIC4uLiBdCgo+IC1pbnQgZHJtX2dlbV9mYl9pbml0X3dpdGhfZnVuY3Moc3Ry
dWN0IGRybV9kZXZpY2UgKmRldiwKPiAtCQkJICAgICAgIHN0cnVjdCBkcm1fZnJhbWVidWZmZXIg
KmZiLAo+IC0JCQkgICAgICAgc3RydWN0IGRybV9maWxlICpmaWxlLAo+IC0JCQkgICAgICAgY29u
c3Qgc3RydWN0IGRybV9mb3JtYXRfaW5mbyAqaW5mbywKPiAtCQkJICAgICAgIGNvbnN0IHN0cnVj
dCBkcm1fbW9kZV9mYl9jbWQyICptb2RlX2NtZCwKPiAtCQkJICAgICAgIGNvbnN0IHN0cnVjdCBk
cm1fZnJhbWVidWZmZXJfZnVuY3MgKmZ1bmNzKQo+ICtpbnQgZHJtX2dlbV9mYl9wcmVwYXJlKHN0
cnVjdCBkcm1fZGV2aWNlICpkZXYsIHN0cnVjdCBkcm1fZnJhbWVidWZmZXIgKmZiLAo+ICsJCSAg
ICAgICBzdHJ1Y3QgZHJtX2ZpbGUgKmZpbGUsIGNvbnN0IHN0cnVjdCBkcm1fZm9ybWF0X2luZm8g
KmluZm8sCj4gKwkJICAgICAgIGNvbnN0IHN0cnVjdCBkcm1fbW9kZV9mYl9jbWQyICptb2RlX2Nt
ZCkKClsgLi4uIF0KCj4gK0VYUE9SVF9TWU1CT0xfR1BMKGRybV9nZW1fZmJfcHJlcGFyZSk7Cgpb
U2V2ZXJpdHk6IExvd10KU2hvdWxkIHRoZSBEUk0gY29yZSBoZWxwZXIgY2hhbmdlcyBiZSBzcGxp
dCBpbnRvIGEgc2VwYXJhdGUgcHJlcmVxdWlzaXRlCmNvbW1pdD8KClRoaXMgcGF0Y2ggaXMgdGl0
bGVkIGFzIGEgZHJtL21lc29uIGZpeCB3aXRoIEZpeGVzOiBiYmJlNzc1ZWM1YjUgKCJkcm06IEFk
ZApzdXBwb3J0IGZvciBBbWxvZ2ljIE1lc29uIEdyYXBoaWMgQ29udHJvbGxlciIpLCB5ZXQgaXQg
ZXhwb3J0cyB0aGUgbmV3CmRybV9nZW1fZmJfcHJlcGFyZSgpIGhlbHBlciBhbmQgY2hhbmdlcyBk
cm1fZ2VtX2ZiX2FmYmNfaW5pdCgpIHByZWNvbmRpdGlvbnMKd2l0aG91dCBtZW50aW9uaW5nIGVp
dGhlciBpbiB0aGUgY2hhbmdlbG9nLgoKQnVuZGxpbmcgYSBuZXcgZXhwb3J0ZWQgRFJNIGNvcmUg
QVBJIGludG8gYSBkcml2ZXIgZml4IHJlZHVjZXMgY29yZSByZXZpZXcKdmlzaWJpbGl0eSBhbmQg
Y29tcGxpY2F0ZXMgc3RhYmxlIGJhY2twb3J0cy4KCkFsc28sIG1lc29uX2ZiX2NyZWF0ZSgpIGNo
ZWNrcyBhZmJjLT5vZmZzZXQgKyBhZmJjLT5hZmJjX3NpemUgbG9jYWxseSByYXRoZXIKdGhhbiBo
YW5kbGluZyBhZmJjX2ZiLT5vZmZzZXQgaW4gZHJtX2dlbV9mYl9hZmJjX2luaXQoKS4gIEEgcHJl
cmVxdWlzaXRlCmRybS9nZW0tZmItaGVscGVyIGNvbW1pdCBjb3VsZCBhZGQgZHJtX2dlbV9mYl9w
cmVwYXJlKCkgYW5kIHRoYXQgb2Zmc2V0IGNoZWNrLAprZWVwaW5nIHRoZSBkcm0vbWVzb24gZml4
IHNlbGYtY29udGFpbmVkLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlr
by5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNy1tZXNvbi1nMTJhLW9zZDItdjUtMC1iNTFiODg3MjBh
YTdAYmF5bGlicmUuY29tP3BhcnQ9MQoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0Bs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtYW1sb2dpYwo=
