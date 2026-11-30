Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B144606A31C
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 12:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=m1wkzpoz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4fAT6X4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vs5zmNvn1pLDgn3L8ZfHYG3p+OR0S9Lh/4yt53lwbjU=; b=m1wkzpozmbHjwTYr+ycCYA1obK
	295a6BlTD8thzkIz6DW3U9E1A59qDHfoO03Vf6lDyjsxarkt+S+k5stig9VYV8ukmFiiS/c3nMEux
	td+ECAY8onVVzuHtZgeucrqRZ2qu9lO4p3Co/O8jbuLCQyZjDBaApLuAcEfBuRuP6PEKiHQ9F/3h6
	9Gi9767fr5QKJeBfnnY4mzhLvYHfWjYHCxt7tx4EUxX775MfmCci1Am52KYV17RBfQEcW3+X1ZsK1
	dXSLO+6CGdfWz98aapk6Gu9IfWrUw4uCgTgFPbEdASfGVZIpuoJ3JiuycHehr20WUo1yNiNPvb2Wf
	GOdohOYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY09f-00000004So1-3TQV;
	Mon, 30 Nov 2026 12:06:47 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY09d-00000004Snj-2shO
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 12:06:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0CFB742E8B;
	Mon, 30 Nov 2026 12:06:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A49991F00896;
	Mon, 30 Nov 2026 12:06:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796040404;
	bh=FG9GNl0B5ky64lll17ayUZToO9ngc2aXovRba39u/9Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g4fAT6X452a3I0hWSo+F/3zWBLJ8xQbJvxOONCAKmJx/iwHKbfO8xJBnGMIp3avFY
	 KlvA1pCw1VF3944XEpZLA91ce5wx1zx4OFTqWb01pog+a5ek8JkWK8aFnK0Uw8GoxA
	 t2r2EyHF14vC+3yTgn9OExuK6QbYWaOcLknEvrdAicbZenKoDyZ6cKEuzEXCPiPguh
	 Jl5V9SjQAwYPWiGD7obeLvHV3DarRxLLHvJpvE5ix3hExujNiQWQso3XO2p7E0majs
	 UMoFT9wVe8glJe5m/74OZOEzwflX6/RyCf82l7FIKC0qeEVQKEjz79OXe96q5vCWeE
	 aJhAXqVM0g3lg==
Message-ID: <sashiko-outbox-241019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
Date: Mon, 30 Nov 2026 12:06:44 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtMb3ddIHB3bTogbWVzb246IHVucmVw
bGFjZWQgWFlaIHBsYWNlaG9sZGVyIGFuZCBpbmNvbXBsZXRlIGNvbW1pdAogIG1lc3NhZ2UKLSBb
TG93XSBwd206IG1lc29uOiB1bmFkZHJlc3NlZCB2NCBmZWVkYmFjayBvbiBNRVNPTl9OVU1fUFdN
UyBhbmQgWFlaCiAgcGxhY2Vob2xkZXIKLS0KCmNvbW1pdCBkYzYzY2RiODhjYzZiZmFiZjVjYzcw
ZWI4ZjY2NGNkZWQ5YTExM2QzCkF1dGhvcjogWGlhbndlaSBaaGFvIDx4aWFud2VpLnpoYW9AYW1s
b2dpYy5jb20+Cgo+IHB3bTogbWVzb246IGFkZCB0aGUgUFdNIGNvdW50IGRyaXZlciBkYXRhCj4K
PiBUbyBwcmVwYXJlIGFkZGluZyBzdXBwb3J0IGZvciBYWVogd2hpY2ggZG9lc24ndCBoYXZlIDIg
YnV0IDEKPiBQV00gb3V0cHV0cywgbWFrZSB0aGUgdmFyaW91cyBsb29wcyBpdGVyYXRlciB1c2lu
ZyBjaGlwLT5ucHdtCj4gaW5zdGVhZCBvZiB0aGUgY29uc3RhbnQgTUVTT05fTlVNX1BXTVMuCj4K
PiBSZXZpZXdlZC1ieTogQWxleGFuZHJlIE1lcmduYXQgPGFtZXJnbmF0QGJheWxpYnJlLmNvbT4K
PiBTaWduZWQtb2ZmLWJ5OiBYaWFud2VpIFpoYW8gPHhpYW53ZWkuemhhb0BhbWxvZ2ljLmNvbT4K
CltTZXZlcml0eTogTG93XQpUaGUgY29tbWl0IG1lc3NhZ2Ugc3RpbGwgY29udGFpbnMgdGhlIGxp
dGVyYWwgcGxhY2Vob2xkZXIgIlhZWiIgaW5zdGVhZCBvZgpuYW1pbmcgdGhlIHRhcmdldCBBbWxv
Z2ljIFNvQ3MgKFM2LCBTNyBhbmQgUzdEKSBhbmQgaGFzIGEgdHlwbyBpbgoiaXRlcmF0ZXIiLiAg
SXQgYWxzbyBvbWl0cyB0aGF0IHRoaXMgcGF0Y2ggYWRkcyBucHdtIHRvIHN0cnVjdAptZXNvbl9w
d21fZGF0YSwgc2V0cyAubnB3bSA9IDIgZm9yIGV4aXN0aW5nIHZhcmlhbnRzLCBhbmQgcGFzc2Vz
CnBkYXRhLT5ucHdtIHRvIGRldm1fcHdtY2hpcF9hbGxvYygpIGluIG1lc29uX3B3bV9wcm9iZSgp
LgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9wd20vcHdtLW1lc29uLmMgYi9kcml2ZXJzL3B3bS9w
d20tbWVzb24uYwo+IGluZGV4IDNhMjhjODUzMDg5ZjguLjQyMmFhOGJiMjBiNDQgMTAwNjQ0Cj4g
LS0tIGEvZHJpdmVycy9wd20vcHdtLW1lc29uLmMKPiArKysgYi9kcml2ZXJzL3B3bS9wd20tbWVz
b24uYwo+IEBAIC0xMDgsNiArMTA4LDcgQEAgc3RydWN0IG1lc29uX3B3bV9kYXRhIHsKPiAgCWlu
dCAoKmNoYW5uZWxzX2luaXQpKHN0cnVjdCBwd21fY2hpcCAqY2hpcCk7Cj4gIAlib29sIGhhc19j
b25zdGFudDsKPiAgCWJvb2wgaGFzX3BvbGFyaXR5Owo+ICsJdTggbnB3bTsKPiAgfTsKPiAgCj4g
IHN0cnVjdCBtZXNvbl9wd20gewo+IEBAIC00NDAsNyArNDQxLDcgQEAgc3RhdGljIGludCBtZXNv
bl9wd21faW5pdF9jbG9ja3NfbWVzb244YihzdHJ1Y3QgcHdtX2NoaXAgKmNoaXAsCj4gIAljaGFy
IG5hbWVbMjU1XTsKPiAgCWludCBlcnI7Cj4gIAo+IC0JZm9yIChpID0gMDsgaSA8IE1FU09OX05V
TV9QV01TOyBpKyspIHsKPiArCWZvciAoaSA9IDA7IGkgPCBjaGlwLT5ucHdtOyBpKyspIHsKClsg
Li4uIF0KCj4gQEAgLTY5OSw5ICs3MTAsMTAgQEAgc3RhdGljIGludCBtZXNvbl9wd21fcHJvYmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKPiAgewo+ICAJc3RydWN0IHB3bV9jaGlwICpj
aGlwOwo+ICAJc3RydWN0IG1lc29uX3B3bSAqbWVzb247Cj4gKwljb25zdCBzdHJ1Y3QgbWVzb25f
cHdtX2RhdGEgKnBkYXRhID0gb2ZfZGV2aWNlX2dldF9tYXRjaF9kYXRhKCZwZGV2LT5kZXYpOwo+
ICAJaW50IGVycjsKPiAgCj4gLQljaGlwID0gZGV2bV9wd21jaGlwX2FsbG9jKCZwZGV2LT5kZXYs
IE1FU09OX05VTV9QV01TLCBzaXplb2YoKm1lc29uKSk7Cj4gKwljaGlwID0gZGV2bV9wd21jaGlw
X2FsbG9jKCZwZGV2LT5kZXYsIHBkYXRhLT5ucHdtLCBzaXplb2YoKm1lc29uKSk7CgpbU2V2ZXJp
dHk6IExvd10KQXMgcmVwb3J0ZWQgYnkgVXdlIEtsZWluZS1Lw7ZuaWcgb24gdjQgWzFdLCBjYW4g
TUVTT05fTlVNX1BXTVMgYmUgZHJvcHBlZCBpbgp0aGlzIGNvbW1pdCBub3cgdGhhdCB0aGUgY2hh
bm5lbCBjb3VudCBjb21lcyBmcm9tIHBkYXRhLT5ucHdtPwpkcml2ZXJzL3B3bS9wd20tbWVzb24u
YyBzdGlsbCBkZWZpbmVzIE1FU09OX05VTV9QV01TIHRvIHNpemUKbWVzb25fcHdtX3Blcl9jaGFu
bmVsX2RhdGFbXSBhbmQgbWVzb24tPmNoYW5uZWxzW10uCgpbMV0gaHR0cHM6Ly9sb3JlLmtlcm5l
bC5vcmcvci9hdzAxT0FJeTRnR2pYdkRJQG1vbm9jZXJvcwoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTEzMC1zNi1zNy1wd20tdjUt
MC0zOTY5MzVkMjk4N2RAYW1sb2dpYy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51
eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
