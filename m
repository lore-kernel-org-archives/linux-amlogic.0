Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E68F9606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 05:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lp8oiuy7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNKJV9LY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yJRg/flL1sRXGfeDqGUgXqPu5ksAY/3mWWUpQjFmV4I=; b=lp8oiuy7xB1sqZHGVpTVb4dCVj
	4cCZJZF3gLR/r+b1vH6xKyTJ+iwQUt5aW0TWUfv8afgc5LEUFjfQhOMGMsAMfZET65wyl3Tdano8m
	CuLTcnwbA/g/mizGHPFooqNEeTPBytgp/azQXGQAYSBzp+m3iysPGaxsNqq3PKz1Qt589OQTNUT/k
	MgxddL4E2OpcqPWMnDKLpCSp8NoHXGtpr7GpxBD+QQHCfbooANs6IVxABVgszIb6gidghDlrBRjC/
	iUtDqtSwCWM6C7Pbn6n8jHmrwCHz8ayvLvxYCuiCXtcbZBTZWse0BzZL4sNL7yhrZ08QTmHexKehb
	xUHxqeaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3GH-00000001cae-3SP3;
	Mon, 28 Dec 2026 05:27:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi3GG-00000001caM-2ayL;
	Mon, 28 Dec 2026 05:27:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 61D4A433AF;
	Mon, 28 Dec 2026 05:27:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD3011F000D9;
	Mon, 28 Dec 2026 05:27:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798435628;
	bh=+ShL2QuD/ILBGynb9Z6zUnKi7If4BxAzm7iGK8Oyk6c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eNKJV9LYAlWAmUyVsCG7ZKiWgAzamdO9JNCf4UpsC0DFU8qJhpJR5NHA+VWQe0t+7
	 mZ07HWvV9hDw4d0iyjEqoQjXusv5u7Z7fFmIRevIvZBgCP3CRroaPcFW/VMb5WX98I
	 zVJ+U/PyWVlhEtQpTQUEiKocHG1Q/x1B4NdWc+xba5mX6t6Iy7l50XuZ4+u7TsJUjT
	 HC7enpJSNUYCty0hwHTFxNaj8BvZq3/Bn266f4fWei6n7ZBroKsxdTmJnX9EOHKvVR
	 A64Bij1TP/QsbsOnLiH3fBmC2gW/MjRlqRtOjPt+xq1SiKHk2DHfI1V/mdXN+rGpXz
	 xj+YXWoKNeUPA==
Message-ID: <sashiko-outbox-289999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] arm64: dts: amlogic: gx: add CVBS DAC PHY
 support
To: "Cheng Li" <cheng.li@amlogic.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
References: <20261228-cvbs-community-v2-0-aae2a041b48b@amlogic.com>
 <20261228-cvbs-community-v2-6-aae2a041b48b@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 05:27:07 +0000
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
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBhcm02NDogZHRzOiBtZXNv
bi1neDogdW5jb25kaXRpb25hbCB2cHUgcGh5cyBicmVha3MgRFJNL0hETUkKICB3aXRob3V0IFBI
WQotIFtMb3ddIGR0LWJpbmRpbmdzOiBtZXNvbi1neDogdmlkZW8tZGFjQDJmNCB2aW9sYXRlcwog
IGFtbG9naWMsbWVzb24tZ3gtaGhpLXN5c2N0cmwKLS0KCmNvbW1pdCAxOWUwNzJmMGE2MGRiZWIz
ZWZhOWQ3MmY2ODYxYmMxMWI4MDk5ZWI2CkF1dGhvcjogQ2hlbmcgTGkgPGNoZW5nLmxpQGFtbG9n
aWMuY29tPgoKYXJtNjQ6IGR0czogYW1sb2dpYzogZ3g6IGFkZCBDVkJTIERBQyBQSFkgc3VwcG9y
dAoKVGhpcyBjb21taXQgYWRkcyB0aGUgY3Zic19kYWMgUEhZIG5vZGUgdW5kZXIgc3lzY3RybCBp
biBtZXNvbi1neC5kdHNpLCBzZXRzCnRoZSBTb0Mtc3BlY2lmaWMgY29tcGF0aWJsZXMgaW4gbWVz
b24tZ3hiYi5kdHNpIGFuZCBtZXNvbi1neGwuZHRzaSwgYW5kCnJlZmVyZW5jZXMgdGhlIFBIWSBm
cm9tIHRoZSB2cHUgbm9kZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1s
b2dpYy9tZXNvbi1neC5kdHNpIGIvYXJjaC9hcm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4
LmR0c2kKPiBpbmRleCBjMWQ4ZTgxZDk1Y2I5Li5mYzgyNGZiMmZkMWVkIDEwMDY0NAo+IC0tLSBh
L2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNvbi1neC5kdHNpCj4gKysrIGIvYXJjaC9h
cm02NC9ib290L2R0cy9hbWxvZ2ljL21lc29uLWd4LmR0c2kKPiBAQCAtNTg5LDEyICs1ODksMTkg
QEAgaGl1YnVzOiBidXNAYzg4M2MwMDAgewo+ICAJCQlzeXNjdHJsOiBzeXN0ZW0tY29udHJvbGxl
ckAwIHsKPiAgCQkJCWNvbXBhdGlibGUgPSAiYW1sb2dpYyxtZXNvbi1neC1oaGktc3lzY3RybCIs
ICJzaW1wbGUtbWZkIiwgInN5c2NvbiI7Cj4gIAkJCQlyZWcgPSA8MCAwIDAgMHg0MDA+Owo+ICsJ
CQkJI2FkZHJlc3MtY2VsbHMgPSA8MT47Cj4gKwkJCQkjc2l6ZS1jZWxscyA9IDwxPjsKPiAgCj4g
IAkJCQlwd3JjOiBwb3dlci1jb250cm9sbGVyIHsKPiAgCQkJCQljb21wYXRpYmxlID0gImFtbG9n
aWMsbWVzb24tZ3hiYi1wd3JjIjsKPiAgCQkJCQkjcG93ZXItZG9tYWluLWNlbGxzID0gPDE+Owo+
ICAJCQkJCWFtbG9naWMsYW8tc3lzY3RybCA9IDwmc3lzY3RybF9BTz47Cj4gIAkJCQl9Owo+ICsK
PiArCQkJCWN2YnNfZGFjOiB2aWRlby1kYWNAMmY0IHsKPiArCQkJCQlyZWcgPSA8MHgyZjQgMHg4
PjsKPiArCQkJCQkjcGh5LWNlbGxzID0gPDA+Owo+ICsJCQkJfTsKCltTZXZlcml0eTogTG93XQpE
b2VzIHZpZGVvLWRhY0AyZjQgZmFpbCBkdGJzX2NoZWNrIGFnYWluc3QgYW1sb2dpYyxtZXNvbi1n
eC1oaGktc3lzY3RybC55YW1sPwoKYW1sb2dpYyxtZXNvbi1neC1oaGktc3lzY3RybC55YW1sIGRl
ZmluZXMgdmlkZW8tZGFjIHVuZGVyIHByb3BlcnRpZXMgd2l0aAphZGRpdGlvbmFsUHJvcGVydGll
czogZmFsc2UgaW5zdGVhZCBvZiBtYXRjaGluZyBedmlkZW8tZGFjQFswLTlhLWZdKyQgdW5kZXIK
cGF0dGVyblByb3BlcnRpZXMsIHNvIGR0YnNfY2hlY2sgcmVqZWN0cyB2aWRlby1kYWNAMmY0IG9u
IGFsbCBHWCBEVEJzLgpNb3ZpbmcgdmlkZW8tZGFjIHRvIHBhdHRlcm5Qcm9wZXJ0aWVzIGluIHRo
YXQgc2NoZW1hIGZpeGVzIHRoZSBtaXNtYXRjaC4KClsgLi4uIF0KCj4gQEAgLTY1OSw2ICs2NjYs
OCBAQCB2cHU6IHZwdUBkMDEwMDAwMCB7Cj4gIAkJCSNhZGRyZXNzLWNlbGxzID0gPDE+Owo+ICAJ
CQkjc2l6ZS1jZWxscyA9IDwwPjsKPiAgCQkJYW1sb2dpYyxjYW52YXMgPSA8JmNhbnZhcz47Cj4g
KwkJCXBoeXMgPSA8JmN2YnNfZGFjPjsKPiArCQkJcGh5LW5hbWVzID0gImN2YnMtZGFjIjsKCltT
ZXZlcml0eTogSGlnaF0KQ2FuIGFkZGluZyBwaHlzID0gPCZjdmJzX2RhYz4gdW5jb25kaXRpb25h
bGx5IHRvIHZwdSBicmVhayBIRE1JIGFuZCB0aGUKZW50aXJlIG1lc29uLWRybSBkcml2ZXIgd2hl
biBDT05GSUdfUEhZX01FU09OX0NWQlNfREFDIGlzIGRpc2FibGVkPwoKRFJNX01FU09OIHVzZXMg
aW1wbHkgUEhZX01FU09OX0NWQlNfREFDLCBzbyBDT05GSUdfUEhZX01FU09OX0NWQlNfREFDPW4g
d2l0aApDT05GSUdfR0VORVJJQ19QSFk9eSBpcyBhIHZhbGlkIGNvbmZpZ3VyYXRpb24uICBPbiBi
b2FyZHMgd2l0aCBhIENWQlMKY29ubmVjdG9yLCBtZXNvbl9lbmNvZGVyX2N2YnNfZ2V0X3BoeSgp
IGNhbGxzIGRldm1fcGh5X29wdGlvbmFsX2dldCgpLCB3aGljaApvbmx5IG1hcHMgLUVOT0RFViB0
byBOVUxMLgoKQmVjYXVzZSB0aGUgRFQgcGh5cyBwcm9wZXJ0eSBpcyBwcmVzZW50IHdpdGggbm8g
cmVnaXN0ZXJlZCBQSFkgcHJvdmlkZXIsCl9vZl9waHlfZ2V0X3dpdGhfYXJncygpIHJldHVybnMg
LUVQUk9CRV9ERUZFUi4gIFRoYXQgcHJvcGFnYXRlcyBvdXQgb2YKbWVzb25fZW5jb2Rlcl9jdmJz
X3Byb2JlKCkgYW5kIGFib3J0cyBtZXNvbl9kcnZfYmluZF9tYXN0ZXIoKSBiZWZvcmUgSERNSQph
bmQgRFJNIHJlZ2lzdHJhdGlvbiBydW4uCgpJbiBhZGRpdGlvbiwgcGFyc2VfcGh5cyBpbiBvZl9z
dXBwbGllcl9iaW5kaW5ncyBjcmVhdGVzIGEgbWFuZGF0b3J5CmZ3X2RldmxpbmsgZGVwZW5kZW5j
eSBmcm9tIGN2YnNfZGFjIHRvIHZwdS4gIFdoZW5ldmVyIG5vIGRyaXZlciBiaW5kcyB0bwpjdmJz
X2RhYywgdnB1IHByb2JlIGJsb2NrcyB1bnRpbCBkZWZlcnJlZF9wcm9iZV90aW1lb3V0IGV4cGly
ZXMgKG9yCmluZGVmaW5pdGVseSksIGFmZmVjdGluZyBIRE1JLW9ubHkgYm9hcmRzIGFuZCBvbGRl
ciBrZXJuZWxzIHdpdGggdGhpcyBEVEIuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6
Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjI4LWN2YnMtY29tbXVuaXR5LXYyLTAtYWFl
MmEwNDFiNDhiQGFtbG9naWMuY29tP3BhcnQ9NgoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1s
b2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
