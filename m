Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C05E8606A6B0
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:12:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D5/DtayC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnQfwclA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/q4EZwlV0s3w0hIJy2I0Jcxrozlm6EF5KHyDZDKnnUk=; b=D5/DtayCDB36BvnKQfLcSFiAov
	YliWKaGifT2VIclaGKMmRI+Q4OVh3sAQEYsUJ6tBMOcGHZpnY4NIq8W79T/IqclkSUP/oMPTf04NH
	Ax/ftGd3CEjazhfjuf5jjhDq78ilwRGNTeUMNRRLY6tzyrALvpRW3tXUp7CzV3xu44+TYub2MyB+K
	qMdc0pxuxAw0Zd+qG1SnudkfeERrqgDCnhYSM4TFhcb+rvQT/Zk+EzIrTuXdkShGqXvT8KIfWc2ic
	AXzbVrgWU4t70jd5EDZwup9dMU1ccpK+aDF6QmsJpfj4J8yLSkoTSW+/zvczqdCcsOyQZEhW3Ibj3
	03Ttx2/Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgYh-00000004YiC-02Qy;
	Sun, 13 Dec 2026 10:11:59 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgYf-00000004Yhm-0dyb;
	Sun, 13 Dec 2026 10:11:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2B97260C9E;
	Sun, 13 Dec 2026 10:11:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9311F01562;
	Sun, 13 Dec 2026 10:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797156715;
	bh=JvmkqU/nsUQ+2DBUEKIAbMggI4ONEsF1fr48Toxdd9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XnQfwclAEFWwUSoFwL1Oh/5GfzD0tLBp1QotigFN5vv+osMJpaPNNitopSo/DR6ul
	 5cK+8C3ge3AuiTj5DHCJOHISrmiMq52zLJZZThOgBbRy1FasFaoo21U1d4JJDJR7TK
	 RJdzr1XT4fdCXOlFaGWZT8JE8xy96F17an4wFBV36YeP2kuJUWe9aXDp8efjpRf2og
	 s+DzKxOcvjD711Aq2ryHDtRyEMglK3hZzvMvyJZ6o0oa0IRrDvHxnLTgNjTqRVc2Aa
	 UQDaox8jddUyKVjrIdzwJlNY+rToNjsBeOJWTVAXI+6yuIZYzfMbaX4PUv4hpiUTpI
	 ZRq94CH0Ea2eA==
Message-ID: <sashiko-outbox-266610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 13/22] dt-bindings: display: amlogic: add the T7 VPU
 and HDMI TX
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-14-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-14-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:11:54 +0000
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
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBk
aXNwbGF5OiBtb25vbGl0aGljIFQ3IFZQVS9IRE1JIG5vZGUgc3RyYWRkbGVzCiAgYXBiNCwgb21p
dHMgcG9ydHMKLSBbTWVkaXVtXSBkdC1iaW5kaW5nczogZGlzcGxheTogYW1sb2dpYyxzZWN1cmUt
bW9uaXRvciBjb25mbGljdHMgd2l0aAogIHRoZXJtYWwgc2NoZW1hCi0gW0xvd10gZHQtYmluZGlu
Z3M6IGRpc3BsYXk6IGludGVycnVwdHMgbGlzdGVkIGJlZm9yZSBjbG9ja3MgaW4KICBhbWxvZ2lj
LHQ3LXZwdS1oZG1pCi0tCgpjb21taXQgNWExY2EyZmY4OTU5N2VmMDM5N2ZiYWZjZjM2N2EzOWNl
Y2MwZDQ2MgpBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4KCmR0LWJpbmRp
bmdzOiBkaXNwbGF5OiBhbWxvZ2ljOiBhZGQgdGhlIFQ3IFZQVSBhbmQgSERNSSBUWAoKVGhpcyBw
YXRjaCBhZGRzIGEgRGV2aWNlIFRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBBbWxvZ2ljIFQ3
IFZpZGVvClByb2Nlc3NpbmcgVW5pdCBhbmQgSERNSSB0cmFuc21pdHRlciBpbiBhIHNpbmdsZSBu
b2RlLCBhbmQgcmVnaXN0ZXJzIHRoZQpmaWxlIGluIE1BSU5UQUlORVJTLgoKPiBkaWZmIC0tZ2l0
IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkvYW1sb2dpYyx0Ny12
cHUtaGRtaS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL2Rpc3BsYXkv
YW1sb2dpYyx0Ny12cHUtaGRtaS55YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAw
MDAwMDAwMDAwMDAwLi43NDg2MTRlN2ZhMmFlCj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9kaXNwbGF5L2FtbG9naWMsdDctdnB1LWhkbWku
eWFtbAo+IEBAIC0wLDAgKzEsMTc5IEBACgpbIC4uLiBdCgo+ICtwcm9wZXJ0aWVzOgo+ICsgIGNv
bXBhdGlibGU6Cj4gKyAgICBjb25zdDogYW1sb2dpYyx0Ny12cHUtaGRtaQo+ICsKPiArICByZWc6
Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVlBVIHJlZ2lzdGVycwo+ICsg
ICAgICAtIGRlc2NyaXB0aW9uOiBIRE1JIHRyYW5zbWl0dGVyIHRvcCByZWdpc3RlcnMKPiArICAg
ICAgLSBkZXNjcmlwdGlvbjogSERNSSB0cmFuc21pdHRlciBjb3JlIHJlZ2lzdGVycwo+ICsKPiAr
ICByZWctbmFtZXM6Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBjb25zdDogdnB1Cj4gKyAgICAg
IC0gY29uc3Q6IGhkbWl0eF90b3AKPiArICAgICAgLSBjb25zdDogaGRtaXR4X2NvcgoKW1NldmVy
aXR5OiBNZWRpdW1dClNob3VsZCB0aGUgVlBVIGFuZCBIRE1JIHRyYW5zbWl0dGVyIGJlIHNwbGl0
IGludG8gc2VwYXJhdGUgbm9kZXMgY29ubmVjdGVkCmJ5IE9GIGdyYXBoIHBvcnRzIHJhdGhlciB0
aGFuIGNvbWJpbmVkIGludG8gb25lIG5vZGU/CgpJbiBhcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9n
aWMvYW1sb2dpYy10Ny5kdHNpLCBhcGI0OiBidXNAZmUwMDAwMDAgb3ducwoweGZlMDAwMDAwLi4w
eGZlNDgwMDAwLiAgUGxhY2luZyBoZG1pdHhfdG9wICgweGZlMzAwMDAwKSBhbmQgaGRtaXR4X2Nv
cgooMHhmZTM4MDAwMCkgaW4gYSBzb2MgY2hpbGQgbm9kZSBhbG9uZ3NpZGUgdnB1ICgweGZmMDAw
MDAwKSBvdmVybGFwcyBhcGI0CmZyb20gb3V0c2lkZSB0aGUgYnVzLgoKVGhlIHR3byBibG9ja3Mg
YWxzbyBoYXZlIHNlcGFyYXRlIGNsb2NrcywgaW50ZXJydXB0cywgcmVzZXRzLCBhbmQgYW4KSERN
SS1vbmx5IFBIWSBhbmQgYXVkaW8gREFJLCB3aGlsZSBhbWxvZ2ljLHQ3LXB3cmMuaCBkZWZpbmVz
IE1JUEktRFNJIGFuZAplRFAgcG93ZXIgZG9tYWlucyBmb3Igb3RoZXIgVlBVIG91dHB1dHMuCgpG
aW5hbGx5LCB1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlIHdpdGggbm8gcG9ydCBvciBwb3J0
cyBwcm9wZXJ0aWVzCnJlamVjdHMgYm9hcmQgRFRTIG5vZGVzIGxpbmtpbmcgdGhlIG91dHB1dCB0
byBhbiBoZG1pLWNvbm5lY3RvciBvciBicmlkZ2UuClNwbGl0dGluZyBWUFUgYW5kIEhETUkgVFgg
b250byB0aGVpciByZXNwZWN0aXZlIGJ1c2VzIHdpdGggT0YgZ3JhcGggcG9ydHMsCm1hdGNoaW5n
IGFtbG9naWMsbWVzb24tdnB1LnlhbWwsIGF2b2lkcyBsb2NraW5nIGluIGEgYnJva2VuIERUIEFC
SS4KCj4gKwo+ICsgIGludGVycnVwdHM6Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBkZXNjcmlw
dGlvbjogRU5DUCB2c3luYwo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBIRE1JIHRyYW5zbWl0dGVy
IGhvdCBwbHVnCj4gKwo+ICsgIGludGVycnVwdC1uYW1lczoKPiArICAgIGl0ZW1zOgo+ICsgICAg
ICAtIGNvbnN0OiB2c3luYwo+ICsgICAgICAtIGNvbnN0OiBocGQKPiArCj4gKyAgY2xvY2tzOgoK
W1NldmVyaXR5OiBMb3ddCkRUIGJpbmRpbmdzIGZvbGxvdyB0aGUgY2Fub25pY2FsIHByb3BlcnR5
IG9yZGVyIHdpdGggY2xvY2tzIGFuZCBjbG9jay1uYW1lcwpiZWZvcmUgaW50ZXJydXB0cyBhbmQg
aW50ZXJydXB0LW5hbWVzLiAgSGVyZSBpbnRlcnJ1cHRzIGFuZCBpbnRlcnJ1cHQtbmFtZXMKcHJl
Y2VkZSBjbG9ja3MgYW5kIGNsb2NrLW5hbWVzIGluIHByb3BlcnRpZXMsIHJlcXVpcmVkLCBhbmQg
dGhlIGV4YW1wbGUKbm9kZS4KClsgLi4uIF0KCj4gKyAgYW1sb2dpYyxzZWN1cmUtbW9uaXRvcjoK
PiArICAgICRyZWY6IC9zY2hlbWFzL3R5cGVzLnlhbWwjL2RlZmluaXRpb25zL3BoYW5kbGUKPiAr
ICAgIGRlc2NyaXB0aW9uOgo+ICsgICAgICBTZWN1cmUgbW9uaXRvciB0aGF0IHNlbGVjdHMgdGhl
IHZpZGVvIGVuY29kZXIgb2YgdGhlIEhETUkKPiArICAgICAgdHJhbnNtaXR0ZXIuCgpbU2V2ZXJp
dHk6IE1lZGl1bV0KRG9lcyByZWRlZmluaW5nIGFtbG9naWMsc2VjdXJlLW1vbml0b3IgYXMgYSBi
YXJlIHBoYW5kbGUgY29uZmxpY3Qgd2l0aApEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGlu
Z3MvdGhlcm1hbC9hbWxvZ2ljLHRoZXJtYWwueWFtbD8KClRoYXQgc2NoZW1hIGRlZmluZXMgYW1s
b2dpYyxzZWN1cmUtbW9uaXRvciBhcyBhIDItY2VsbCBwaGFuZGxlLWFycmF5ICh1c2VkCmFzIDwm
c20gMT4gaW4gYW1sb2dpYy10Ny5kdHNpKSwgc28gZGVmaW5pbmcgaXQgYXMgYSBwaGFuZGxlIGhl
cmUgY2F1c2VzIGEKZ2xvYmFsIGR0c2NoZW1hIHR5cGUgY29uZmxpY3QgdGhhdCBicmVha3MgZHRf
YmluZGluZ19jaGVjay4gIFVzaW5nCnNlY3VyZS1tb25pdG9yLCBhcyBpbiBudm1lbS9hbWxvZ2lj
LG1lc29uLWd4YmItZWZ1c2UueWFtbCwgYXZvaWRzIHRoaXMuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjEzMTAwNDIxLjkwNzc5
OS0xLXRhbnVyZUBsaW51eC5jb20/cGFydD0xMwoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
