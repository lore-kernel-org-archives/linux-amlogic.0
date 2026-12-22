Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C06606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 21:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ofUd3VZ/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMLlcVqq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yEHzjjOhghXsf+VVPiQBrTObR3F1SERivpj9unsmFo4=; b=ofUd3VZ/jV+0oxqKZ7YdSttIs/
	eCF4sBU4m6vkAIBQP2BBRDBhCuy3Hl8HyaxEd9+bp8pq0ykltMKFRvwn5PpTZgw2IsXAxeBI999au
	9bQTsxbiBIPt3d9nFcSghq51oMTQ8iXuKgT5bSrJ5yuDR70Cyh5rH5bmctJ3thaowNCKRX2Jdh7I2
	ayafUQGPjbdCFwDi9btIBkrTIv+dZUiFddNtZt8XmAS6fFYyq3OYE7GXuG6NGP+z3z3OJdqOOqQmf
	rhjp3Z4CogTJESE5vK18lM4YLOurBmdLXf2hMhjwtwsONwwiSeyu6VM0pfFeU7bKBv9Xj+pmBJMVr
	sLncCv1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6zg-0000000BaJ9-3Csc;
	Tue, 22 Dec 2026 21:02:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6zf-0000000BaJ0-13dX
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 21:01:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8526A60574;
	Tue, 22 Dec 2026 21:01:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15C191F000DA;
	Tue, 22 Dec 2026 21:01:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973318;
	bh=DMUE//zBoXSLRdMxOZRAge3ZHoOcRbEn/lA9ssjvdEM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jMLlcVqqP+Mm75X3/DphnuoRdePPvh5D+/rcGRrdLTm1o6OaO9uCLRzT4zJ4UuTp+
	 1OufDjPZmX3GKbf8tnBm8p+FQhqKlsq9723JwO2L6GaMD5OE7YiDBwJHeHxOpFO/SV
	 robHKMpo9sOQX6BB1GNUZ4cemrhUe6UFl3334xha2e65zEhYwhXRCIyK99dwzfbjNr
	 9TDQPM5WAkphtBmAsX66SZ6DExwZmalpF6b4qBp5InhWE6T9cdcvnpPdgEDFbs5Pn/
	 7pnOpUn8p8pI1PHFKdyQdnYBLnpTqHV1pSQImyVs3L8PZAc6W7kv/FnBWQaTpRyU6n
	 1MURjPWpfBIDA==
Message-ID: <sashiko-outbox-284990@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFT v4 07/13] clk: meson: pll: avoid infinite recursion
 when rolling back rate
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261222-aml_pll_clock-v4-7-ea35e7707803@aliel.fr>
References: <20261222-aml_pll_clock-v4-0-ea35e7707803@aliel.fr>
 <20261222-aml_pll_clock-v4-7-ea35e7707803@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:01:57 +0000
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gY2xrOiBtZXNvbjogcGxsOiBp
bmNvbnNpc3RlbnQgcHJfd2Fybi9wcl9lcnIgbG9nZ2luZyBvbiBsb2NrCiAgZmFpbHVyZQotLQoK
Y29tbWl0IDJjNDkxNGM2ZjdhNjVjZDYzNWMyZTg3MGJiY2E4YWFhNTljZmJlMDIKQXV0aG9yOiBS
b25hbGQgQ2xhdmVhdSA8bGludXgta2VybmVsLWRldkBhbGllbC5mcj4KCmNsazogbWVzb246IHBs
bDogYXZvaWQgaW5maW5pdGUgcmVjdXJzaW9uIHdoZW4gcm9sbGluZyBiYWNrIHJhdGUKClRoaXMg
Y29tbWl0IGFkZHMgYSB0cnlfcm9sbGJhY2sgcGFyYW1ldGVyIHRvIGEgbmV3Cl9fbWVzb25fY2xr
X3BsbF9zZXRfcmF0ZSgpIGhlbHBlciBzbyB0aGF0IHJlc3RvcmluZyB0aGUgcHJldmlvdXMgcmF0
ZSBvbiBhClBMTCBsb2NrIGZhaWx1cmUgaXMgYXR0ZW1wdGVkIGF0IG1vc3Qgb25jZSBpbnN0ZWFk
IG9mIHJlY3Vyc2luZwppbmRlZmluaXRlbHkuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9t
ZXNvbi9jbGstcGxsLmMgYi9kcml2ZXJzL2Nsay9tZXNvbi9jbGstcGxsLmMKPiBpbmRleCA3MjA5
MmU0NzdjNjkyLi4wZjcyOWFjMWY5ZGExIDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvY2xrL21lc29u
L2Nsay1wbGwuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2Nsay1wbGwuYwoKWyAuLi4gXQoK
PiBAQCAtNTA1LDIwICs1MDYsMzEgQEAgc3RhdGljIGludCBtZXNvbl9jbGtfcGxsX3NldF9yYXRl
KHN0cnVjdCBjbGtfaHcgKmh3LCB1bnNpZ25lZCBsb25nIHJhdGUsCj4gIAo+ICAJcmV0ID0gbWVz
b25fY2xrX3BsbF9lbmFibGUoaHcpOwo+ICAJaWYgKHJldCkgewo+IC0JCXByX3dhcm4oIiVzOiBw
bGwgJXMgZGlkbid0IGxvY2ssIHRyeWluZyB0byBzZXQgb2xkIHJhdGUgJWx1XG4iLAo+IC0JCQlf
X2Z1bmNfXywgY2xrX2h3X2dldF9uYW1lKGh3KSwgb2xkX3JhdGUpOwo+IC0JCS8qCj4gLQkJICog
RklYTUU6IERvIHdlIHJlYWxseSBuZWVkL3dhbnQgdGhpcyBIQUNLID8KPiAtCQkgKiBJdCBsb29r
cyB1bnNhZmUuIHdoYXQgaGFwcGVucyBpZiB0aGUgY2xvY2sgZ2V0cyBpbnRvIGEKPiAtCQkgKiBi
cm9rZW4gc3RhdGUgYW5kIHdlIGNhbid0IGxvY2sgYmFjayBvbiB0aGUgb2xkX3JhdGUgPyBMb29r
cwo+IC0JCSAqIGxpa2UgYW4gaW5maW5pdGUgcmVjdXJzaW9uIGlzIHBvc3NpYmxlCj4gLQkJICov
Cj4gLQkJbWVzb25fY2xrX3BsbF9zZXRfcmF0ZShodywgb2xkX3JhdGUsIHBhcmVudF9yYXRlKTsK
PiArCQlpZiAodHJ5X3JvbGxiYWNrKQo+ICsJCQlwcl93YXJuKCIlczogcGxsICVzIGRpZG4ndCBs
b2NrIHdpdGggcmF0ZSAlbHVcbiIsCj4gKwkJCQlfX2Z1bmNfXywgY2xrX2h3X2dldF9uYW1lKGh3
KSwgcmF0ZSk7Cj4gKwkJZWxzZQo+ICsJCQlwcl9lcnIoIiVzOiBwbGwgJXMgZGlkbid0IGxvY2sg
d2l0aCByYXRlICVsdVxuIiwKPiArCQkJCV9fZnVuY19fLCBjbGtfaHdfZ2V0X25hbWUoaHcpLCBy
YXRlKTsKPiArCj4gKwkJLyogRklYTUU6IERvIHdlIHJlYWxseSBuZWVkL3dhbnQgdGhpcyBIQUNL
ID8gKi8KPiArCQlpZiAodHJ5X3JvbGxiYWNrICYmIG9sZF9yYXRlKSB7Cj4gKwkJCXByX3dhcm4o
IiVzOiB0cnlpbmcgdG8gcmVzdG9yZSBvbGQgcmF0ZSAlbHVcbiIsCj4gKwkJCQlfX2Z1bmNfXywg
b2xkX3JhdGUpOwo+ICsJCQlfX21lc29uX2Nsa19wbGxfc2V0X3JhdGUoaHcsIG9sZF9yYXRlLCBw
YXJlbnRfcmF0ZSwKPiArCQkJCQkJIGZhbHNlKTsKPiArCQl9Cj4gIAl9CgpbU2V2ZXJpdHk6IExv
d10KU2hvdWxkIHRoZSBwcl93YXJuKCkgdnMgcHJfZXJyKCkgY2hlY2sgbWF0Y2ggdGhlIHRyeV9y
b2xsYmFjayAmJiBvbGRfcmF0ZQpjb25kaXRpb24gYmVsb3c/CgpXaGVuIG9sZF9yYXRlIGlzIDAg
KGZvciBleGFtcGxlLCBpZiBhIHByZS1kaXZpZGVyIHdpdGgKQ0xLX0RJVklERVJfSU5WQUxJRF9a
RVJPIGxlYXZlcyBjbGtfaHdfZ2V0X3JhdGUoKSBhdCAwIHdoaWxlIHBsbC0+ZW4gaXMKc2V0KSBh
bmQgbWVzb25fY2xrX3BsbF9lbmFibGUoKSBmYWlscywgdGhpcyBsb2dzIG9ubHkgYSB3YXJuaW5n
IGFuZCBza2lwcwpyb2xsYmFjaywgcmV0dXJuaW5nIC1FSU8gd2l0aG91dCBlbWl0dGluZyBwcl9l
cnIoKS4KCkFsc28sIHRoZSByZXR1cm4gdmFsdWUgb2YgdGhlIHJlY3Vyc2l2ZSBfX21lc29uX2Ns
a19wbGxfc2V0X3JhdGUoKSBjYWxsIGlzCmlnbm9yZWQsIHNvIGlmIG1lc29uX2Nsa19nZXRfcGxs
X211bHQoKSByZXR1cm5zIC1FSU5WQUwgZWFybHkgZHVyaW5nCnJvbGxiYWNrLCBpdCBleGl0cyBi
ZWZvcmUgbG9nZ2luZyBwcl9lcnIoKSBhcyB3ZWxsLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3
IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyMi1hbWxfcGxsX2Nsb2NrLXY0
LTAtZWEzNWU3NzA3ODAzQGFsaWVsLmZyP3BhcnQ9NwoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgt
YW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
