Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CB89606A69E
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WSheqTLc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHSfj7zF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TFepQ2O3QiUF3KQSxuErIRfV3t7e8DgHkY09onPdXrw=; b=WSheqTLcmZk94sVB+aibblY8iz
	rXYN5J9UUvNOR8ugQjo1+DbmfKGDKsSL7Ly6oMZKKKT/nYu+lWrFSpNh6IRczjYS4Z+m9fJcJ2mk9
	jmj2CBwsL+HW0ik4WOK4AxHF8aEQzh4XbLLMwUMbWlixtcdNP2NqUeZiA4uS3q+meKSSH0Ot602nz
	uMnwZA/bnaxSU9IRa5f4+uhW2Ie8UNsHbpPxJ7F3dlA0CGF9vFiRnG1+5KIbb5HiSS2E0Rb9iI5mM
	I8qkukURDhEKKivZ424fuMmeSuTHRjTkmb4rQUmxLzEdMEWif+TFpjBe20EygpRUOgZG1oxirftgs
	/3JKZELw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr9-00000004jcU-3wnG;
	Sun, 13 Dec 2026 11:35:07 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchr6-00000004jUe-2vEe;
	Sun, 13 Dec 2026 11:35:04 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CCB0760E89;
	Sun, 13 Dec 2026 11:35:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A9871F0180B;
	Sun, 13 Dec 2026 11:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161703;
	bh=neuMQ8RM+3QFliVYJp1xA6k81G/qRXlEH+YFRmP3rjA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHSfj7zFWomvbVmoTzXG6BJFPBZDqp346tqNhQQQBsWky2SfKeOMJr0sttIqddQp7
	 EHfV/+cw8m6qQV2L3Qsu+bL53jMN0mQRxhYZDhjbZXEGpiJjQ7Qr6KaSLRRj2fdRkO
	 ZwpT65jLOAvTuxrEsjcUD/6kaP58Sl7+JiXH//7SDCLmhmYBKeykhHv77N5IX7Adh+
	 k6z8Kl7OWzSSivDgIJ7RVVwRxBtSyouy/S8ad4T6IrNAr+x54B97mgptTeZmlfmbID
	 B5gDEJRHyPLrSSChWVGxvdjPxNIt039G/A4JHIzaEWLvCagFtHLRrAO6RobkhQRuq8
	 Hmz5XzZmkHmIQ==
Message-ID: <sashiko-outbox-266697@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] phy: amlogic: phy-meson-g12a-usb2: add T7
 support
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-3-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-3-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:35:02 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHBoeTogYW1sb2dpYzog
aW5jb21wbGV0ZSBUNyB1bndpbmQgb24gdGltZW91dCBpbgogIHBoeV9tZXNvbl9nMTJhX3VzYjJf
aW5pdCgpCi0gW01lZGl1bV0gcGh5OiBhbWxvZ2ljOiBtaXNzaW5nIFQ3IHRlYXJkb3duIGFuZCBy
ZXNldCBpbgogIHBoeV9tZXNvbl9nMTJhX3VzYjJfZXhpdCgpCi0tCgpjb21taXQgYmIwMTQ3ZTQ0
Zjc1YTgxZmNkMWEwYzkzNDcyNmIzMTkzNGE2ZWU3MApBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFu
dXJlQGxpbnV4LmNvbT4KCnBoeTogYW1sb2dpYzogcGh5LW1lc29uLWcxMmEtdXNiMjogYWRkIFQ3
IHN1cHBvcnQKClRoaXMgY29tbWl0IGFkZHMgQW1sb2dpYyBUNyBzdXBwb3J0IHRvIHRoZSBHMTJB
IFVTQjIgUEhZIGRyaXZlciwgaW5jbHVkaW5nClQ3LXNwZWNpZmljIFBIWSB0dW5pbmcgdmFsdWVz
LCBhIGxldmVsLWNvbnRyb2xsZWQgcmVzZXQgc2VxdWVuY2UsIGFuZCBwb3J0CmNvbnRyb2wgcmVn
aXN0ZXIgaW5pdGlhbGl6YXRpb24uCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9hbWxvZ2lj
L3BoeS1tZXNvbi1nMTJhLXVzYjIuYyBiL2RyaXZlcnMvcGh5L2FtbG9naWMvcGh5LW1lc29uLWcx
MmEtdXNiMi5jCj4gaW5kZXggNWZlOWQ0ODRkMzQ5OS4uYjIwMTU2ZWJmNWEzNSAxMDA2NDQKPiAt
LS0gYS9kcml2ZXJzL3BoeS9hbWxvZ2ljL3BoeS1tZXNvbi1nMTJhLXVzYjIuYwo+ICsrKyBiL2Ry
aXZlcnMvcGh5L2FtbG9naWMvcGh5LW1lc29uLWcxMmEtdXNiMi5jCgpbIC4uLiBdCgo+IEBAIC0x
NzgsNyArMjEyLDE1IEBAIHN0YXRpYyBpbnQgcGh5X21lc29uX2cxMmFfdXNiMl9pbml0KHN0cnVj
dCBwaHkgKnBoeSkKPiAgCWlmIChyZXQpCj4gIAkJcmV0dXJuIHJldDsKPiAgCj4gLQlyZXQgPSBy
ZXNldF9jb250cm9sX3Jlc2V0KHByaXYtPnJlc2V0KTsKPiArCWlmIChwcml2LT5zb2NfaWQgPT0g
TUVTT05fU09DX1Q3KSB7Cj4gKwkJcmV0ID0gcmVzZXRfY29udHJvbF9hc3NlcnQocHJpdi0+cmVz
ZXQpOwo+ICsJCWlmICghcmV0KSB7Cj4gKwkJCWZzbGVlcChSRVNFVF9DT01QTEVURV9USU1FKTsK
PiArCQkJcmV0ID0gcmVzZXRfY29udHJvbF9kZWFzc2VydChwcml2LT5yZXNldCk7Cj4gKwkJfQo+
ICsJfSBlbHNlIHsKPiArCQlyZXQgPSByZXNldF9jb250cm9sX3Jlc2V0KHByaXYtPnJlc2V0KTsK
PiArCX0KPiAgCWlmIChyZXQpIHsKPiAgCQljbGtfZGlzYWJsZV91bnByZXBhcmUocHJpdi0+Y2xr
KTsKPiAgCQlyZXR1cm4gcmV0OwoKW1NldmVyaXR5OiBNZWRpdW1dClNob3VsZCBwaHlfbWVzb25f
ZzEyYV91c2IyX2V4aXQoKSBhbHNvIHRlYXIgZG93biBwcml2LT5wb3J0X2N0cmwgYW5kIGFzc2Vy
dAp0aGUgbGV2ZWwgcmVzZXQgb24gTUVTT05fU09DX1Q3PwoKUmlnaHQgbm93IHBoeV9tZXNvbl9n
MTJhX3VzYjJfZXhpdCgpIG9ubHkgY2FsbHMgcmVzZXRfY29udHJvbF9yZXNldCgpIGFuZApkaXNh
YmxlcyBwcml2LT5jbGsuICBPbiBhbWxvZ2ljLHQ3LXJlc2V0LCByZXNldF9jb250cm9sX3Jlc2V0
KCkgZW1pdHMgYQpzaG9ydCBwdWxzZSBvbiByZXNldF9vZmZzZXQgaW5zdGVhZCBvZiBob2xkaW5n
IHRoZSBsZXZlbCByZXNldC4KCldoZW4gdGhlIFBIWSBleGl0cyBvbiBzdXNwZW5kIG9yIGRyaXZl
ciB1bmJpbmQsIHRoaXMgbGVhdmVzIFUyUF9SMCBvdXQgb2YKVTJQX1IwX1BPV0VSX09OX1JFU0VU
IHdpdGggVTJQX1IwX0RSVl9WQlVTIGFuZCBVMlBfUjBfSURfUFVMTFVQIHN0aWxsCmVuYWJsZWQg
YWZ0ZXIgcHJpdi0+Y2xrIGlzIGdhdGVkIG9mZi4KClsgLi4uIF0KCj4gKwlpZiAocHJpdi0+c29j
X2lkID09IE1FU09OX1NPQ19UNykgewo+ICsJCXJldCA9IHBoeV9tZXNvbl90N191c2IyX3BvcnRf
aW5pdChwcml2KTsKPiArCQlpZiAocmV0KSB7Cj4gKwkJCWRldl9lcnIocHJpdi0+ZGV2LCAiUEhZ
IG5vdCByZWFkeVxuIik7Cj4gKwkJCWNsa19kaXNhYmxlX3VucHJlcGFyZShwcml2LT5jbGspOwo+
ICsJCQlyZXR1cm4gcmV0Owo+ICsJCX0KPiArCX0KPiArCj4gIAlyZXR1cm4gMDsKPiAgfQoKW1Nl
dmVyaXR5OiBNZWRpdW1dCkRvZXMgdGhpcyB0aW1lb3V0IHBhdGggbGVhdmUgdGhlIFQ3IHBvcnQg
Y29udHJvbCBibG9jayBhbmQgUEhZIHJlc2V0IGhhbGYKaW5pdGlhbGl6ZWQgd2hlbiBwaHlfbWVz
b25fdDdfdXNiMl9wb3J0X2luaXQoKSBmYWlscz8KCkJlZm9yZSBwb2xsaW5nIFUyUF9SMV9QSFlf
UkVBRFksIHBoeV9tZXNvbl90N191c2IyX3BvcnRfaW5pdCgpIHNldHMKVTJQX1IwX0RSVl9WQlVT
IGFuZCBVMlBfUjBfSURfUFVMTFVQIGFuZCBjbGVhcnMgVTJQX1IwX1BPV0VSX09OX1JFU0VULiAg
T24KdGltZW91dCwgdGhpcyBwYXRoIGRpc2FibGVzIHByaXYtPmNsayB3aXRob3V0IHJvbGxpbmcg
YmFjayBVMlBfUjAgb3IKcmUtYXNzZXJ0aW5nIHByaXYtPnJlc2V0LgoKQmVjYXVzZSBwaHlfaW5p
dCgpIGRvZXMgbm90IGluY3JlbWVudCBwaHktPmluaXRfY291bnQgd2hlbiAtPmluaXQoKSBmYWls
cywKcGh5X2V4aXQoKSB3aWxsIG5ldmVyIHJ1biB0byBjbGVhbiB1cCB0aGF0IGhhcmR3YXJlIHN0
YXRlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRj
aHNldC8yMDI2MTIxMzExMjUxMC45NjExNDEtMS10YW51cmVAbGludXguY29tP3BhcnQ9MgoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
