Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E72E606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 14:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzJIXmma;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zo0K7Ij2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vx0XAvgPEsVqG5B0tU111bZZQZAtyun8lwK7htMZV88=; b=QzJIXmmaR6m1uUcousejJfvcPO
	98eEHNQEkyrwXn2bIBVXfMOm8IgjnzcEyta5qhv22h7OmWVV8V8OcG2rkUKeTqYEjXwHx70X0LC22
	Aqq0z5AVqU/9sE6jPFKGNXQVqw4ljmLPUMmw3Nv9DjKHPcrJWdGOfE9dgVHFdlM+XYk8YpTSdRFvh
	2EdZ0eN4xcJRWPC8yBngjNRB7q2eHh6iaEjYtNaczzJMSJOl8H36eR5Ori6YlGPBHIro+llg5liKw
	nlajl6ThtdFWMOSu+o6xz0Ze6pG3WDxXDnmIHnxmhC2Fb4xrUkHBN3AetaDx+Sgb3qW9x1Oi29ece
	1bz8OtbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYXX-00000002hsN-0jSV;
	Fri, 18 Dec 2026 14:02:31 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYXV-00000002hrY-3R4J
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 14:02:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 424ED60CBA;
	Fri, 18 Dec 2026 14:02:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE661F000DB;
	Fri, 18 Dec 2026 14:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602549;
	bh=38shfMpkNrib5bmwuiJLiEg+9Tw5DInBaNHD+u2X1BU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zo0K7Ij2c96CMTFryBkf9Eb07PMSnv8bQZkdmrjetpWzcV4836JdPaiu1AcsiGgcC
	 8rA3PDNTZY34YTZrNIcIGKsxpcCiQlNgmL1L/ahE3/I28+3S1PS4KR+n/xZO0FFWE8
	 ni53jNuxv6Q1c7y+R23UXPxbZrPROj+EdzSGFMALxJfwPs68GuKb3ELXUDQvfMWxfQ
	 52v6IpVZKolUaqV4NVQO6ecg9m6ppWF2bKbUPOHuN4KvsXOly5gMRsDEeKCcy0NGbX
	 QeD17FCPya6ljcikEY9gT4X5K13VCRrQT166a7KB5giX+Vq5ylqvXMe1+WReg5+lLM
	 Tj3XncnNJ3cyg==
Message-ID: <sashiko-outbox-277850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 07/20] drm/meson: introduce VPU pipeline definitions
To: "Ao Xu" <ao.xu@amlogic.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261218-meson-vpu-pipeline-v1-7-f693ed1dc1d9@amlogic.com>
References: <20261218-meson-vpu-pipeline-v1-0-f693ed1dc1d9@amlogic.com>
 <20261218-meson-vpu-pipeline-v1-7-f693ed1dc1d9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 14:02:28 +0000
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
X-Spam-Status: No, score=-10.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGRybS9tZXNvbjogc2lu
Z2xlLU9TRCBjYW52YXMgcG9vbCBpbiBtZXNvbl92cHVfcGlwZWxpbmUgZHJvcHMKICBHMTJBIE9T
RDIKLSBbTG93XSBkcm0vbWVzb246IHVuZG9jdW1lbnRlZCBvd25lcnNoaXAgYW5kIGluY29uc2lz
dGVudCBuYW1pbmcgaW4KICBwaXBlbGluZSBBUElzCi0tCgpjb21taXQgYzBkYzdjMWI3NWU4NTRj
NDQwYmE3MmY1OTg4YzljZWIyYzI4NjBiMgpBdXRob3I6IEFvIFh1IDxhby54dUBhbWxvZ2ljLmNv
bT4KCmRybS9tZXNvbjogaW50cm9kdWNlIFZQVSBwaXBlbGluZSBkZWZpbml0aW9ucwoKVGhpcyBj
b21taXQgYWRkcyBtZXNvbl9waXBlbGluZS5oIHdpdGggdGhlIFZQVSBwaXBlbGluZSBhbmQgcGlw
ZWxpbmUKc3RhdGUgc3RydWN0dXJlcyBhbG9uZyB3aXRoIGRlY2xhcmF0aW9ucyBmb3IgcGlwZWxp
bmUgbGlmZWN5Y2xlLCBhdG9taWMKY2hlY2svY29tbWl0LCBhbmQgY2FudmFzIGFsbG9jYXRpb24g
aGVscGVycy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9tZXNvbi9tZXNvbl9waXBl
bGluZS5oIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3BpcGVsaW5lLmgKPiBuZXcgZmls
ZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjRiN2NiYTE4ZjU0MWIKPiAtLS0g
L2Rldi9udWxsCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3BpcGVsaW5lLmgK
PiBAQCAtMCwwICsxLDExMyBAQAoKWyAuLi4gXQoKPiArI2RlZmluZSBPU0RfQ0FOVkFTX05VTSAg
Mgo+ICsjZGVmaW5lIFZEX0NBTlZBU19OVU0gIDYKPiArCj4gKy8qCj4gKyAqIE9uZSBwaXBlbGlu
ZSBwZXIgQ1JUQwo+ICsgKi8KPiArc3RydWN0IG1lc29uX3ZwdV9waXBlbGluZSB7Cj4gKwl1MzIg
cGlwZV9pbmRleDsKPiArCWNvbnN0IHN0cnVjdCBtZXNvbl92cHVfcGlwZWxpbmVfZGVzYyAqZGVz
YzsKPiArCXN0cnVjdCBkcm1fY3J0YyAqY3J0YzsKPiArCXN0cnVjdCBtZXNvbl92cHVfYmxvY2sg
KmJsb2NrczsKPiArCXUzMiBudW1fYmxvY2tzOwo+ICsJc3RydWN0IG1lc29uX3JkbWFfY2hhbm5l
bCAqcmRtYV9oYW5kbGU7Cj4gKwo+ICsJc3RydWN0IG1lc29uX2NhbnZhcyAqY2FudmFzOwo+ICsJ
dTggY2FudmFzX29zZFtPU0RfQ0FOVkFTX05VTV07Cj4gKwl1OCBjYW52YXNfdmRbVkRfQ0FOVkFT
X05VTV07Cj4gKwl1OCBvc2RfZnJvbnRfaWR4Owo+ICsJdTggZnJvbnRfaWR4Owo+ICt9OwoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkNhbiBzdHJ1Y3QgbWVzb25fdnB1X3BpcGVsaW5lIHN1cHBvcnQgc2lt
dWx0YW5lb3VzIE9TRDEgYW5kIE9TRDIgcGxhbmVzCm9uIEcxMkEgd2l0aCBhIHNpbmdsZSBjYW52
YXNfb3NkW09TRF9DQU5WQVNfTlVNXSBhcnJheSBhbmQgc2NhbGFyCm9zZF9mcm9udF9pZHg/CgpC
ZWZvcmUgdGhpcyBzZXJpZXMsIG1lc29uX2Rydl9iaW5kX21hc3RlcigpIGFsbG9jYXRlZCBzZXBh
cmF0ZSBjYW52YXNlcwpwcml2LT5jYW52YXNfaWRfb3NkWzBdIGZvciBPU0QxIGFuZCBwcml2LT5j
YW52YXNfaWRfb3NkWzFdIGZvciBHMTJBCk9TRDIuCgpMYXRlciBwYXRjaGVzIGluIHRoaXMgc2Vy
aWVzIGNvbnN1bWUgYWxsIG9mIHBpcGUtPmNhbnZhc19vc2RbXSBhbmQKcGlwZS0+b3NkX2Zyb250
X2lkeCBmb3IgT1NEMSBhbmQgZHJvcCB0aGUgbGVnYWN5IE9TRDIgcGF0aHMgd2hpbGUgc3RpbGwK
cmVnaXN0ZXJpbmcgRzEyQSBPU0QyIHZpYSBtZXNvbl9wbGFuZV9jcmVhdGUocHJpdiwgMSkuICBB
cyBhIHJlc3VsdCwKYXRvbWljIGNvbW1pdHMgdG8gT1NEMiBzdWNjZWVkIHdoaWxlIGl0cyBvdXRw
dXQgaXMgc2lsZW50bHkgZHJvcHBlZC4KClRyYWNraW5nIGNhbnZhcyBJRHMgYW5kIGZyb250LWJ1
ZmZlciBpbmRpY2VzIHBlciBPU0QgcGxhbmUgKG9yIHBlciBPU0QKYmxvY2spIHdvdWxkIHByZXNl
cnZlIEcxMkEgT1NEMiBzdXBwb3J0LgoKWyAuLi4gXQoKPiArLyogbGlmZWN5Y2xlICovCj4gK2lu
dCBtZXNvbl92cHVfcGlwZWxpbmVfaW5pdChzdHJ1Y3QgZGV2aWNlICpkZXYsIHN0cnVjdCBtZXNv
bl92cHVfcGlwZWxpbmUgKnBpcGVsaW5lLAo+ICsJCQkgICAgY29uc3Qgc3RydWN0IG1lc29uX3Zw
dV9waXBlbGluZV9kZXNjICpkZXNjLAo+ICsJCQkgICAgY29uc3Qgc3RydWN0IG1lc29uX3ZwdV9k
YXRhICpkYXRhKTsKPiArdm9pZCBtZXNvbl92cHVfcGlwZWxpbmVfZGVzdHJveShzdHJ1Y3QgbWVz
b25fdnB1X3BpcGVsaW5lICpwaXBlKTsKClsgLi4uIF0KCj4gK2ludCBtZXNvbl92cHVfcGlwZWxp
bmVfaW5pdF9ibG9jayhzdHJ1Y3QgbWVzb25fdnB1X3BpcGVsaW5lICpwaXBlKTsKClsgLi4uIF0K
Cj4gK2ludCBtZXNvbl9hbGxvY19jYW52YXNlcyhzdHJ1Y3QgbWVzb25fY2FudmFzICpjYW52YXMs
IHU4ICppZHMsIGludCBjb3VudCk7Cj4gK3ZvaWQgbWVzb25fZnJlZV9jYW52YXNlcyhzdHJ1Y3Qg
bWVzb25fY2FudmFzICpjYW52YXMsIHU4ICppZHMsIGludCBjb3VudCk7CgpbU2V2ZXJpdHk6IExv
d10KU2hvdWxkIHRoZXNlIG5ldyBwaXBlbGluZSBhbmQgY2FudmFzIEFQSXMgZG9jdW1lbnQgdGhl
aXIgb3duZXJzaGlwCmV4cGVjdGF0aW9ucyBhbmQgYWxpZ24gdGhlaXIgbmFtaW5nIHdpdGggZXhp
c3RpbmcgY29udmVudGlvbnM/CgptZXNvbl92cHVfcGlwZWxpbmVfaW5pdCgpIGluaXRpYWxpemVz
IGNhbGxlci1vd25lZCBzdG9yYWdlIHdpdGgKZGV2bS1hbGxvY2F0ZWQgYmxvY2tzLCB5ZXQgaXMg
cGFpcmVkIHdpdGggbWVzb25fdnB1X3BpcGVsaW5lX2Rlc3Ryb3koKQppbnN0ZWFkIG9mIF9maW5p
KCkuICBOb3RoaW5nIGRvY3VtZW50cyB0aGF0IGRlc3Ryb3koKSBkb2VzIG5vdCBmcmVlIHBpcGUK
b3IgcGlwZS0+YmxvY2tzIHdoaWxlIHRlYXJpbmcgZG93biBpbml0X2Jsb2NrKCkgc3RhdGUgYW5k
IHJkbWFfaGFuZGxlLgoKU2ltaWxhcmx5LCBtZXNvbl9hbGxvY19jYW52YXNlcygpIGFuZCBtZXNv
bl9mcmVlX2NhbnZhc2VzKCkgaW52ZXJ0IHRoZQptZXNvbl9jYW52YXNfYWxsb2MoKS9tZXNvbl9j
YW52YXNfZnJlZSgpIG5hbWluZyBpbgppbmNsdWRlL2xpbnV4L3NvYy9hbWxvZ2ljL21lc29uLWNh
bnZhcy5oIChhbmQgc2l0IG91dHNpZGUKbWVzb25fdnB1X3BpcGVsaW5lXyopLCB3aXRob3V0IGRv
Y3VtZW50aW5nIHJvbGxiYWNrIG9uIHBhcnRpYWwgZmFpbHVyZS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTgtbWVzb24tdnB1
LXBpcGVsaW5lLXYxLTAtZjY5M2VkMWRjMWQ5QGFtbG9naWMuY29tP3BhcnQ9NwoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWls
aW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
