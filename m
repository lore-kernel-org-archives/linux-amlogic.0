Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D88C8606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 20:59:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tVysAtLE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=az2gRPgf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jChN5ma9TLVcegHqdkGYjfZlnV9fgEIbPw6dwHH7CKg=; b=tVysAtLEtUwenVyTLzsSoxBPh1
	dr7WgNtH4wRBgBXNKlSJfmqEq/EnyQ8SSt/71bABvqoeV9ur5sPQr4AawAhrmb7ITS5TXjAn2hAng
	Bm8tHsJxFGmPHpgBCZ6o6yNJkE3qmriPgWgJwYn7CIOqjHRvu0OYDcGE6C1WmyOHL7NUzacOqqVxr
	PBxg42iF0aVsfjByrJ5RS4AWvaZ+5GvFfjXAzsXiqC2g9wVfG5dVlD4lW4iG1f6t84051R8KbjTQx
	Adm6uU6+IdtavWdYPtfDblyu1Xo6WtOGMAM6nw7eLdiw5nTmY3FwiDb5TlqZGSVXVpvVoA3lmWJgj
	y2ELAQLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUBm-00000003duu-30Mf;
	Sat, 12 Dec 2026 20:59:30 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcUBk-00000003duo-4704
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 20:59:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8994B44198;
	Sat, 12 Dec 2026 20:59:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B0BC1F00936;
	Sat, 12 Dec 2026 20:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797109168;
	bh=A0kSBvVc1J+cQcB1F6LcMS9UwhE8L07ODHC4/H135Ik=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=az2gRPgfkRw2d9VnDF9BjjnmnjP85eLZHF9CdNpeMw3CB8MiNQM7L4XkGKBj12shu
	 2zfwiNq4cH4d2inCICMX+p03aMCl5e/MnEUI72k9SkNYmvE5IAuKqTMSoFUu6Mjjk9
	 a+fxq2niwA4J7/9IKo9+pEaQ8VfOLk+yYviQptYTycIfzWgO59RoUyq2jNhiTu8AsN
	 KmPPjlwcgk/SUCLORqBiWQM703QNE7/HMVh+dmT7rEqnohTgsDjpzMaIA7aF/Y2vVs
	 Nu0UWgN6ipOXeQ/wfWYCJOdiIvzNh6sqeJH/3NH2vGpEFBL7UqfFYJU2ob0PSS3f8N
	 5zWuKDp35drZw==
Message-ID: <sashiko-outbox-266010@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC/RFT v2 06/18] clk: meson: gxbb: enable rate setting
 for vid_pll_div
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
References: <20261212-aml_pll_clock-v2-0-e23b60e8a3d8@aliel.fr>
 <20261212-aml_pll_clock-v2-6-e23b60e8a3d8@aliel.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 20:59:27 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGNsazogbWVzb246IHJv
dW5kaW5nIG1pc21hdGNoIGluIG1lc29uX3ZpZF9wbGxfZGl2IG9wcwotIFtNZWRpdW1dIGNsazog
bWVzb246IGd4YmJfdmlkX3BsbF9kaXYgbGFja3MgQ0xLX1NFVF9SQVRFX0dBVEUgZm9yIGxpdmUK
ICByZXByb2dyYW1taW5nCi0tCgpjb21taXQgMTNhOTI4ZDUxOTY0MTA3YmVmZTIxMGQzMDc5NDEz
ZDY1OTZiNmNlNwpBdXRob3I6IFJvbmFsZCBDbGF2ZWF1IDxsaW51eC1rZXJuZWwtZGV2QGFsaWVs
LmZyPgoKY2xrOiBtZXNvbjogZ3hiYjogZW5hYmxlIHJhdGUgc2V0dGluZyBmb3IgdmlkX3BsbF9k
aXYKClRoaXMgY29tbWl0IHN3aXRjaGVzIGd4YmJfdmlkX3BsbF9kaXYgZnJvbSByZWFkLW9ubHkg
dG8gcmVhZC13cml0ZSBjbG9jawpvcGVyYXRpb25zLCBhZGRzIHRoZSBwcmVzZXQgYml0ZmllbGQg
aW4gSEhJX1ZJRF9QTExfQ0xLX0RJViwgYW5kIGRyb3BzCkNMS19TRVRfUkFURV9QQVJFTlQuCgo+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMgYi9kcml2ZXJzL2Nsay9tZXNv
bi9neGJiLmMKPiBpbmRleCBjMjE3NWRhNmM4ZDgyLi5kMzBjMzhhMzFmODU5IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvY2xrL21lc29uL2d4YmIuYwo+ICsrKyBiL2RyaXZlcnMvY2xrL21lc29uL2d4
YmIuYwoKWyAuLi4gXQoKPiBAQCAtMTk3NSw3ICsxOTgwLDcgQEAgc3RhdGljIHN0cnVjdCBjbGtf
cmVnbWFwIGd4YmJfdmlkX3BsbF9kaXYgPSB7Cj4gIAl9LAo+ICAJLmh3LmluaXQgPSAmKHN0cnVj
dCBjbGtfaW5pdF9kYXRhKSB7Cj4gIAkJLm5hbWUgPSAidmlkX3BsbF9kaXYiLAo+IC0JCS5vcHMg
PSAmbWVzb25fdmlkX3BsbF9kaXZfcm9fb3BzLAo+ICsJCS5vcHMgPSAmbWVzb25fdmlkX3BsbF9k
aXZfb3BzLAoKW1NldmVyaXR5OiBNZWRpdW1dCkRvZXMgbWVzb25fdmlkX3BsbF9kaXZfb3BzIGhh
dmUgYSByb3VuZGluZyBtaXNtYXRjaCBiZXR3ZWVuCnJlY2FsY19yYXRlKCkgYW5kIGRldGVybWlu
ZV9yYXRlKCkvc2V0X3JhdGUoKT8KCkluIGRyaXZlcnMvY2xrL21lc29uL3ZpZC1wbGwtZGl2LmMs
IG1lc29uX3ZpZF9wbGxfZGl2X3JlY2FsY19yYXRlKCkgdXNlcwpESVZfUk9VTkRfVVBfVUxMKCks
IHdoaWxlIG1lc29uX3ZpZF9wbGxfZGl2X2RldGVybWluZV9yYXRlKCkgYW5kCm1lc29uX3ZpZF9w
bGxfZGl2X2dldF9kaXYoKSB1c2UgRElWX1JPVU5EX0NMT1NFU1RfVUxMKCkuICBGb3IgcmVtYWlu
ZGVycwppbiAoMCwgZGl2aWRlciAvIDIpLCBzdWNoIGFzIDE0ODUgTUh6IC8gNywgcmVjYWxjX3Jh
dGUoKSBpcyAxIEh6IGhpZ2hlci4KCldoZW4gaGRtaV9wbGwgY2hhbmdlcyByYXRlLCBjbGtfY2Fs
Y19zdWJ0cmVlKCkgY29tcHV0ZXMgbmV3X3JhdGUgd2l0aApyZWNhbGNfcmF0ZSgpIGFuZCBwYXNz
ZXMgaXQgdG8gbWVzb25fdmlkX3BsbF9kaXZfc2V0X3JhdGUoKSwgd2hlcmUKbWVzb25fdmlkX3Bs
bF9kaXZfZ2V0X2RpdigpIGZhaWxzIHdpdGggLUVJTlZBTC4KClRoZSAxIEh6IGRpc2FncmVlbWVu
dCBhbHNvIGRlZmVhdHMgdGhlIG5vLW9wIGJhaWxvdXQgaW4KY2xrX2NvcmVfc2V0X3JhdGVfbm9s
b2NrKCkgYW5kIGNhdXNlcyBjbGtfc2V0X3JhdGVfcmFuZ2UoKSB0byByZWplY3QKbWluX3JhdGUg
ZXF1YWwgdG8gY2xrX2dldF9yYXRlKCkuCgpbIC4uLiBdCgo+IEBAIC0xOTg4LDcgKzE5OTMsNyBA
QCBzdGF0aWMgc3RydWN0IGNsa19yZWdtYXAgZ3hiYl92aWRfcGxsX2RpdiA9IHsKPiAgCQkJLmlu
ZGV4ID0gLTEsCj4gIAkJfSwKPiAgCQkubnVtX3BhcmVudHMgPSAxLAo+IC0JCS5mbGFncyA9IENM
S19TRVRfUkFURV9QQVJFTlQgfCBDTEtfR0VUX1JBVEVfTk9DQUNIRSwKPiArCQkuZmxhZ3MgPSBD
TEtfR0VUX1JBVEVfTk9DQUNIRSwKPiAgCX0sCj4gIH07CgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hv
dWxkIGd4YmJfdmlkX3BsbF9kaXYgc2V0IENMS19TRVRfUkFURV9HQVRFIG5vdyB0aGF0IGl0IHN1
cHBvcnRzIHJhdGUKY2hhbmdlcz8KCm1lc29uX3ZpZF9wbGxfZGl2X3NldF9yYXRlKCkgdW5jb25k
aXRpb25hbGx5IGNsZWFycyBzZWwsIHByZXNldCwgYW5kIHZhbAphbmQgcHVsc2VzIHByZXNldCBh
Y3Jvc3Mgc2V2ZW4gd3JpdGVzIHRvIEhISV9WSURfUExMX0NMS19ESVYgd2l0aG91dApnYXRpbmcg
VklEX1BMTF9FTiAoZ3hiYl92aWRfcGxsKS4gIFdpdGhvdXQgQ0xLX1NFVF9SQVRFX0dBVEUsIGNo
YW5naW5nCnZpZF9wbGxfZGl2IG9yIGFuIGFuY2VzdG9yIGhkbWlfcGxsIGNhbiBnbGl0Y2ggYWN0
aXZlIHZpZGVvIGNsb2Nrcy4KCkJlY2F1c2Ugc2V0X3JhdGUoKSBob2xkcyBwcmVwYXJlX2xvY2sg
d2hpbGUgY2xrX2VuYWJsZSgpIG9uIGd4YmJfdmlkX3BsbApob2xkcyBvbmx5IGVuYWJsZV9sb2Nr
LCBhIGNvbmN1cnJlbnQgZW5hYmxlIGNhbiBhbHNvIGFzc2VydCBWSURfUExMX0VOCm1pZC1zZXF1
ZW5jZToKCkNQVTAgKHByZXBhcmVfbG9jaykgICAgICAgICAgICAgICBDUFUxIChlbmFibGVfbG9j
aykKY2xrX3NldF9yYXRlKHZpZF9wbGxfZGl2LCAuLi4pCiAgbWVzb25fdmlkX3BsbF9kaXZfc2V0
X3JhdGUoKQogICAgc2VsID0gMCwgcHJlc2V0ID0gMCwgdmFsID0gMAogICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgY2xrX2VuYWJsZShneGJiX3ZpZF9wbGwpCiAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIFZJRF9QTExfRU4gPSAxICA8LS0gZW5hYmxlZCBtaWQtdXBk
YXRlCiAgICBzZWwgPSAuLi4sIHByZXNldCA9IDEsIC4uLgoKQWRkaW5nIENMS19TRVRfUkFURV9H
QVRFIHJhdGUtcHJvdGVjdHMgZ3hiYl92aWRfcGxsX2RpdiBhbmQgaXRzIHBhcmVudHMKdW5kZXIg
cHJlcGFyZV9sb2NrIHdoZW5ldmVyIGd4YmJfdmlkX3BsbCBpcyBwcmVwYXJlZCwgcHJldmVudGlu
ZyBib3RoCmxpdmUgdXBkYXRlcyBhbmQgdGhpcyByYWNlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3
IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIxMi1hbWxfcGxsX2Nsb2Nr
LXYyLTAtZTIzYjYwZThhM2Q4QGFsaWVsLmZyP3BhcnQ9NgoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
