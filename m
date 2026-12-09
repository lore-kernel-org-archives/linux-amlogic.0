Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF8A606A31D
	for <linux-amlogic@archiver.kernel.org>; Wed,  9 Dec 2026 06:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dQ1tlhz7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foupevCQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RqYw5tEAaDBpXNLaWjjQBJw50h5NhHR+PppNYjI6CqQ=; b=dQ1tlhz7pA/poEF7kfuRciFnoV
	/umaG/9JvR8eOs29eRbzB2sIOmJM3WbguG8de2HE3T+4PnpAVRpUEjF76P+OfyT9XlUTLSADu0fO2
	4X+Fi+WvXLwYdhiM40/cKCgHLYnVcQLLjZQsHWSZd4n6u8C2jZQ6L+KVTT6840XyDORMd/WNxaS0l
	QFg4CklmTEB24m78PqnnLov5AJNxYIyBVqS5Im4KvtSmt+4o6Q8r4Vdg0PNpU4U5X2mmtWIrKng/T
	I8o3XreKjJmV1jKKcg10K5b6Gf6JqUGRcfZWa8i2mNXCcbXrU012Wv7PicUBio5s6iGu945WYcfWN
	4elVnMng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBOh-0000000B01t-3rps;
	Wed, 09 Dec 2026 06:43:27 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbBOg-0000000B01U-3igs
	for linux-amlogic@lists.infradead.org;
	Wed, 09 Dec 2026 06:43:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A1EC2440B5;
	Wed,  9 Dec 2026 06:43:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B36F1F00936;
	Wed,  9 Dec 2026 06:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796798606;
	bh=Aq4IGmwqraNDu1Ta+X/3ravfPe/3AGWIQuSyoruHlz4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=foupevCQxySTB2Y8tsMqapzcWwfZkPV680jswpi6OxChi6Z6oCFoHlJHxi2HM2Q4q
	 JwIjCwqREvyGwf8dFbBWfYiLIXFcpd4M3DtB3orAnRRZ5r+qgJQde+u3oyiAuT3+Rw
	 EvV1Q6iDDOpTOlt37cI8NDLZUmm6YE0fdmmXpXFnOTyV0TfVOXEkLfC1oTinpx8Kj2
	 m/8Ls7Z55mjit0zwDeTUU/DL7jHIVW1Q32LWj6ZQazR0ujYv02MIRIuMFdDIz678/N
	 y014FuCFgt5zBt1AnpEP/MO39zpcBakLfA49rpRgoXY1reGgDZ/dWkcSZtUcIYo5xw
	 KkvkcJGMbsxhg==
Message-ID: <sashiko-outbox-258153@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] thermal: amlogic: Support C3 thermal controller
 driver
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
References: <20261209-c3-thermal-v3-0-cbf64958257c@amlogic.com>
 <20261209-c3-thermal-v3-2-cbf64958257c@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:43:25 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSB0aGVybWFsOiBhbWxvZ2lj
OiBjMyBiaW5kaW5nIGZvcmJpZHMgQ0xLSURfU1lTX1RTX1BMTCBidXMgY2xvY2sKLSBbTWVkaXVt
XSB0aGVybWFsOiBhbWxvZ2ljOiBjMy1jcHUtdGhlcm1hbCBiaW5kaW5nIHJlcXVpcmVzCiAgc2Vj
dXJlLW1vbml0b3Igbm90IGFvLXNlY3VyZQotLQoKY29tbWl0IDFhMmIwMzZmY2JiYzFhM2VkZTk1
NDZjMmZjMzcwZjdiN2VhMDkzYmUKQXV0aG9yOiBYaWFud2VpIFpoYW8gPHhpYW53ZWkuemhhb0Bh
bWxvZ2ljLmNvbT4KCnRoZXJtYWw6IGFtbG9naWM6IFN1cHBvcnQgQzMgdGhlcm1hbCBjb250cm9s
bGVyIGRyaXZlcgoKVGhpcyBjb21taXQgYWRkcyBwbGF0Zm9ybSBkYXRhIGFuZCBhbiBPRiBtYXRj
aCBlbnRyeSBmb3IgdGhlIEFtbG9naWMgQzMKQ1BVIHRoZXJtYWwgY29udHJvbGxlciBpbiBhbWxv
Z2ljX3RoZXJtYWwuYy4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGhlcm1hbC9hbWxvZ2ljX3Ro
ZXJtYWwuYyBiL2RyaXZlcnMvdGhlcm1hbC9hbWxvZ2ljX3RoZXJtYWwuYwo+IGluZGV4IDYwNzI4
ZGU2OTY4YWMuLmEwMWFkM2M1NGJlMGYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy90aGVybWFsL2Ft
bG9naWNfdGhlcm1hbC5jCj4gKysrIGIvZHJpdmVycy90aGVybWFsL2FtbG9naWNfdGhlcm1hbC5j
Cj4gQEAgLTI3OSw2ICsyNzksMTIgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBhbWxvZ2ljX3RoZXJt
YWxfZGF0YSBhbWxvZ2ljX3RoZXJtYWxfdDdfcGFyYW0gPSB7Cj4gIAkucmVnbWFwX2NvbmZpZwkJ
PSAmYW1sb2dpY190aGVybWFsX3JlZ21hcF9jb25maWdfZzEyYSwKPiAgfTsKPiAgCj4gK3N0YXRp
YyBjb25zdCBzdHJ1Y3QgYW1sb2dpY190aGVybWFsX2RhdGEgYW1sb2dpY190aGVybWFsX2MzX2Nw
dV9wYXJhbSA9IHsKPiArCS51X2VmdXNlX29mZiA9IDB4MTA4LAo+ICsJLmNhbGlicmF0aW9uX3Bh
cmFtZXRlcnMgPSAmYW1sb2dpY190aGVybWFsX2cxMmEsCj4gKwkucmVnbWFwX2NvbmZpZyA9ICZh
bWxvZ2ljX3RoZXJtYWxfcmVnbWFwX2NvbmZpZ19nMTJhLAo+ICt9OwoKW1NldmVyaXR5OiBNZWRp
dW1dCkRvZXMgYW1sb2dpY190aGVybWFsX2MzX2NwdV9wYXJhbSBtYXRjaCB0aGUgRFQgYmluZGlu
ZyBmb3IKYW1sb2dpYyxjMy1jcHUtdGhlcm1hbD8KCkxlYXZpbmcgdXNlX3NtIGZhbHNlIHNlbmRz
IHByb2JlIHRocm91Z2ggYW1sb2dpY190aGVybWFsX3Byb2JlX3N5c2NvbigpLAp3aGljaCBsb29r
cyB1cCBhbWxvZ2ljLGFvLXNlY3VyZSBhbmQgZmFpbHMgd2l0aCAtRU5PREVWIGlmIGl0IGlzIGFi
c2VudC4KCkluIERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy90aGVybWFsL2FtbG9n
aWMsdGhlcm1hbC55YW1sLCBvbmx5CmFtbG9naWMsYTEtY3B1LXRoZXJtYWwgYW5kIGFtbG9naWMs
ZzEyYS10aGVybWFsIHJlcXVpcmUgYW1sb2dpYyxhby1zZWN1cmUsCnNvIGFtbG9naWMsYzMtY3B1
LXRoZXJtYWwgZmFsbHMgaW50byB0aGUgZWxzZSBicmFuY2ggcmVxdWlyaW5nCmFtbG9naWMsc2Vj
dXJlLW1vbml0b3IuCgpBIGJpbmRpbmctY29tcGxpYW50IEMzIERUIG5vZGUgdGhlcmVmb3JlIGZh
aWxzIHRvIHByb2JlLCB3aGlsZSBhIG5vZGUKc3VwcGx5aW5nIGFtbG9naWMsYW8tc2VjdXJlIGZh
aWxzIGR0YnNfY2hlY2suICBTaG91bGQgYW1sb2dpYyxjMy1jcHUtdGhlcm1hbApiZSBhZGRlZCB0
byB0aGUgYW1sb2dpYyxhby1zZWN1cmUgYnJhbmNoIGluIGFtbG9naWMsdGhlcm1hbC55YW1sLCBv
cgpzaG91bGQgdXNlX3NtIGJlIHNldCB0byB0cnVlIGlmIEMzIHVzZXMgc2VjdXJlIG1vbml0b3Ig
cmVhZG91dD8KClsgLi4uIF0KCj4gQEAgLTI5Niw2ICszMDIsMTAgQEAgc3RhdGljIGNvbnN0IHN0
cnVjdCBvZl9kZXZpY2VfaWQgb2ZfYW1sb2dpY190aGVybWFsX21hdGNoW10gPSB7Cj4gIAkJLmNv
bXBhdGlibGUgPSAiYW1sb2dpYyx0Ny10aGVybWFsIiwKPiAgCQkuZGF0YSA9ICZhbWxvZ2ljX3Ro
ZXJtYWxfdDdfcGFyYW0sCj4gIAl9LAo+ICsJewo+ICsJCS5jb21wYXRpYmxlID0gImFtbG9naWMs
YzMtY3B1LXRoZXJtYWwiLAo+ICsJCS5kYXRhID0gJmFtbG9naWNfdGhlcm1hbF9jM19jcHVfcGFy
YW0sCj4gKwl9LAoKW1NldmVyaXR5OiBIaWdoXQpDYW4gdGhlIEMzIHRoZXJtYWwgc2Vuc29yIGtl
ZXAgd29ya2luZyBhZnRlciBjbGtfZGlzYWJsZV91bnVzZWQoKSB3aGVuCnRoZSBiaW5kaW5nIG9u
bHkgYWxsb3dzIG9uZSBjbG9jaz8KCkluIGRyaXZlcnMvY2xrL21lc29uL2MzLXBlcmlwaGVyYWxz
LmMsIEMzIGhhcyBib3RoIHRoZSBmdW5jdGlvbmFsIGNsb2NrCkNMS0lEX1RTIGFuZCB0aGUgQVBC
IGJ1cyBnYXRlIENMS0lEX1NZU19UU19QTEwgKGMzX3N5c190c19wbGwpLCBhbmQKYzNfc3lzX3Rz
X3BsbCBpcyByZWdpc3RlcmVkIHdpdGggZmxhZ3MgMCAobmVpdGhlciBDTEtfSUdOT1JFX1VOVVNF
RCBub3IKQ0xLX0lTX0NSSVRJQ0FMKS4KCkFsdGhvdWdoIGFtbG9naWNfdGhlcm1hbC5jIGFscmVh
ZHkgdXNlcyBkZXZtX2Nsa19idWxrX2dldF9hbGwoKSwKRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3RoZXJtYWwvYW1sb2dpYyx0aGVybWFsLnlhbWwgcmVzdHJpY3RzCmFtbG9naWMs
YzMtY3B1LXRoZXJtYWwgdG8gYSBzaW5nbGUgY2xvY2sgKGNsb2NrczogbWF4SXRlbXM6IDEgYW5k
CmNsb2NrLW5hbWVzOiBmYWxzZSksIGxlYXZpbmcgQ0xLSURfU1lTX1RTX1BMTCB1bmNsYWltZWQu
CgpPbmNlIGNsa19kaXNhYmxlX3VudXNlZCgpIGdhdGVzIG9mZiBDTEtJRF9TWVNfVFNfUExMIGR1
cmluZyBsYXRlIGJvb3QsCnJlZ2lzdGVyIGFjY2VzcyB0byB0aGUgdGhlcm1hbCBzZW5zb3IgaXMg
Y3V0IG9mZiwgYnJlYWtpbmcKYW1sb2dpY190aGVybWFsX2dldF90ZW1wKCkuICBTaG91bGQgYW1s
b2dpYyxjMy1jcHUtdGhlcm1hbCBiZSBhZGRlZCB0bwp0aGUgdHdvLWNsb2NrIGJyYW5jaCBpbiBh
bWxvZ2ljLHRoZXJtYWwueWFtbCBhbG9uZ3NpZGUgYW1sb2dpYyx0Ny10aGVybWFsPwoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIw
OS1jMy10aGVybWFsLXYzLTAtY2JmNjQ5NTgyNTdjQGFtbG9naWMuY29tP3BhcnQ9MgoKX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBt
YWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
