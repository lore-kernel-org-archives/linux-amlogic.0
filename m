Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35EF5606A327
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 09:17:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M25WS+gG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQaxah8L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JttF3vc6M40yW3W6JW2ijgvC/QxgFpr1e812ekyAfOE=; b=M25WS+gG2LB5f9a4Z7aH5SJ1KJ
	nvy1ODqfm43tc80y/u/1EBX8QUJzusG/98pSgWKWcAnQ5p5DaX7Z38GyGy3gM3KWnyic5ZzAB+/C5
	0KwSsh0vNK0NfK+6fosDpz0cwN+2oUmNeQctmc5g85dArYZD+fYsUeHBH0QReW/pxczG9AvDb9JxO
	2JiKF5H4wDFFl8/i9R473Ax4Ft1olcAIv14Oc3M6vLiNX3NCqudQnX3OZaLpNhTgwR2WAcp8lhT9b
	bvYlRtpma8rDbqaWTQGzboqmIp6BxqRiuWrZTOwVYeTSbaFRS1PMSTytXlot81SqQw69dKu3LAdHm
	ljSzwcpg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJyt-00000007AUg-2ZQB;
	Tue, 01 Dec 2026 09:17:02 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYJys-00000007AUI-21ue
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 09:16:58 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6D49160D72;
	Tue,  1 Dec 2026 09:16:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAC7C1F00897;
	Tue,  1 Dec 2026 09:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116617;
	bh=Zb+cpeBymMrebbsx/JWazMdryaSSZwGF5vskGXMkv/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GQaxah8LQiODfwg9UVl6twfx0ATR0bAM/NeZDF21AngrX6Cbpmd0VqFPbWQbYh7WC
	 +8LCji4CZYIW/+q6CJaDnWsQHbluTjXkEfcAul8+S/VFikBq4394FZwMRuI8uH4bHh
	 0JFvUr/18mGCfHIIPXg/d9eXOoMl3AnzZt7DaLcBf6bNEiINt0qnUWQRk6F65dGqdY
	 z62MWQ/3TqUoufSWyvPWEviFJAPn5Y4ypWd5vXDVW26OMYrjFUz4OKaGTJlOjgcYMF
	 NlXZbvi1HJzMiUqOp5V1R3gikPHgx1+Xtp7wcjRTgl5lFoxargTE1LUaB3gAkvOPvN
	 rLEbeQ5W7iHRA==
Message-ID: <sashiko-outbox-242942@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC RFT v3 07/13] clk: meson: gxbb: Model the PLL
 pre-divider as a divider clock
To: "Jian Hu" <jian.hu@amlogic.com>
Cc: linux-clk@vger.kernel.org, linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-7-f85a4460fd80@amlogic.com>
Date: Tue, 01 Dec 2026 09:16:56 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtIaWdoXSBjbGs6IG1lc29uOiBneGJi
OiBhY2NpZGVudGFsIHJldmVydCBvZiBneGJiX2N0c19lbmNwX3NlbCBtdXgKICBzaGlmdCB0byAy
MAotIFtNZWRpdW1dIGNsazogbWVzb246IGd4YmI6IG1pc3NpbmcgemVyby1kaXZpc29yIGZsYWcg
b24gZ3hiYiBhbmQgZ3hsCiAgaGRtaV9wcmVkaXYKLS0KCmNvbW1pdCAzZWEyNDAzOGU0MTg1ZDU5
MjYxYTA4NjUxNTYzN2UzNWUwZmNiMWVhCkF1dGhvcjogSmlhbiBIdSA8amlhbi5odUBhbWxvZ2lj
LmNvbT4KCmNsazogbWVzb246IGd4YmI6IE1vZGVsIHRoZSBQTEwgcHJlLWRpdmlkZXIgYXMgYSBk
aXZpZGVyIGNsb2NrCgpUaGlzIGNvbW1pdCBtb2RlbHMgdGhlIEdYQkIgYW5kIEdYTCBQTEwgcHJl
LWRpdmlkZXJzIGFzIHNlcGFyYXRlIGRpdmlkZXIKY2xvY2tzIHBhcmVudGluZyB0aGUgRENPcyBh
bmQgcmVwbGFjZXMgdGhlIEdQMCBQTEwgcGFyYW1ldGVyIHRhYmxlcyB3aXRoCm11bHRpcGxpZXIg
cmFuZ2VzLgoKPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9jbGsvbWVzb24vZ3hiYi5jIGIvZHJpdmVy
cy9jbGsvbWVzb24vZ3hiYi5jCj4gaW5kZXggMmQ1MTI4YzBiZjllNi4uYjczNTA3ODhiNzNlZCAx
MDA2NDQKPiAtLS0gYS9kcml2ZXJzL2Nsay9tZXNvbi9neGJiLmMKPiArKysgYi9kcml2ZXJzL2Ns
ay9tZXNvbi9neGJiLmMKWyAuLi4gXQo+IEBAIC0xOTIsNiArMjEwLDI4IEBAIHN0YXRpYyBzdHJ1
Y3QgY2xrX2ZpeGVkX2ZhY3RvciBneGJiX2hkbWlfcGxsX3ByZV9tdWx0ID0gewo+ICAJfSwKPiAg
fTsKPiAgCj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21hcCBneGJiX2hkbWlfcHJlZGl2ID0gewo+
ICsJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFwX2Rpdl9kYXRhKXsKPiArCQkub2Zmc2V0ID0g
SEhJX0hETUlfUExMX0NOVEwsCj4gKwkJLnNoaWZ0CT0gOSwKPiArCQkud2lkdGgJPSA1LAo+ICsJ
CS5mbGFncwk9IENMS19ESVZJREVSX09ORV9CQVNFRCwKPiArCX0sCj4gKwkuaHcuaW5pdCA9ICYo
c3RydWN0IGNsa19pbml0X2RhdGEpewo+ICsJCS5uYW1lID0gImhkbWlfcHJlZGl2IiwKPiArCQku
b3BzID0gJmNsa19yZWdtYXBfZGl2aWRlcl9yb19vcHMsCj4gKwkJLnBhcmVudF9od3MgPSAoY29u
c3Qgc3RydWN0IGNsa19odyAqW10pIHsKPiArCQkJJmd4YmJfaGRtaV9wbGxfcHJlX211bHQuaHcK
PiArCQl9LAo+ICsJCS5udW1fcGFyZW50cyA9IDEsCj4gKwkJLyoKPiArCQkgKiBEaXNwbGF5IGRp
cmVjdGx5IGhhbmRsZSBoZG1pIHBsbCByZWdpc3RlcnMgQVRNLCB3ZSBuZWVkCj4gKwkJICogTk9D
QUNIRSB0byBrZWVwIG91ciB2aWV3IG9mIHRoZSBjbG9jayBhcyBhY2N1cmF0ZSBhcyBwb3NzaWJs
ZQo+ICsJCSAqLwo+ICsJCS5mbGFncyA9IENMS19HRVRfUkFURV9OT0NBQ0hFLAo+ICsJfSwKPiAr
fTsKWyAuLi4gXQo+IEBAIC0yMjksNyArMjY0LDI5IEBAIHN0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21h
cCBneGJiX2hkbWlfcGxsX2RjbyA9IHsKPiAgCQkubmFtZSA9ICJoZG1pX3BsbF9kY28iLAo+ICAJ
CS5vcHMgPSAmbWVzb25fY2xrX3BsbF9yb19vcHMsCj4gIAkJLnBhcmVudF9od3MgPSAoY29uc3Qg
c3RydWN0IGNsa19odyAqW10pIHsKPiAtCQkJJmd4YmJfaGRtaV9wbGxfcHJlX211bHQuaHcKPiAr
CQkJJmd4YmJfaGRtaV9wcmVkaXYuaHcKPiArCQl9LAo+ICsJCS5udW1fcGFyZW50cyA9IDEsCj4g
KwkJLyoKPiArCQkgKiBEaXNwbGF5IGRpcmVjdGx5IGhhbmRsZSBoZG1pIHBsbCByZWdpc3RlcnMg
QVRNLCB3ZSBuZWVkCj4gKwkJICogTk9DQUNIRSB0byBrZWVwIG91ciB2aWV3IG9mIHRoZSBjbG9j
ayBhcyBhY2N1cmF0ZSBhcyBwb3NzaWJsZQo+ICsJCSAqLwo+ICsJCS5mbGFncyA9IENMS19HRVRf
UkFURV9OT0NBQ0hFLAo+ICsJfSwKPiArfTsKPiArCj4gK3N0YXRpYyBzdHJ1Y3QgY2xrX3JlZ21h
cCBneGxfaGRtaV9wcmVkaXYgPSB7Cj4gKwkuZGF0YSA9ICYoc3RydWN0IGNsa19yZWdtYXBfZGl2
X2RhdGEpewo+ICsJCS5vZmZzZXQgPSBISElfSERNSV9QTExfQ05UTCwKPiArCQkuc2hpZnQJPSA5
LAo+ICsJCS53aWR0aAk9IDUsCj4gKwkJLmZsYWdzCT0gQ0xLX0RJVklERVJfT05FX0JBU0VELAo+
ICsJfSwKCltTZXZlcml0eTogTWVkaXVtXQpTaG91bGQgZ3hiYl9oZG1pX3ByZWRpdiBhbmQgZ3hs
X2hkbWlfcHJlZGl2IGFsc28gc2V0CkNMS19ESVZJREVSX0lOVkFMSURfWkVSTz8KClByZXZpb3Vz
bHksIG1lc29uX2Nsa19wbGxfcmVjYWxjX3JhdGUoKSByZXR1cm5lZCAwIHdoZW4gdGhlIHByZS1k
aXZpZGVyIG4KZmllbGQgcmVhZCAwLiAgV2l0aCBvbmx5IENMS19ESVZJREVSX09ORV9CQVNFRCwg
aWYgSEhJX0hETUlfUExMX0NOVExbMTM6OV0KaXMgMCBhdCBib290IGJlZm9yZSB0aGUgZGlzcGxh
eSBkcml2ZXIgaW5pdGlhbGl6ZXMgdGhlIEhETUkgUExMLApkaXZpZGVyX3JlY2FsY19yYXRlKCkg
dHJpZ2dlcnMgYSBXQVJOKCkgZHVyaW5nIGNsb2NrIHJlZ2lzdHJhdGlvbiBhbmQKcmV0dXJucyB0
aGUgcGFyZW50IHJhdGUgaW5zdGVhZCBvZiAwIEh6LgoKWyAuLi4gXQoKPiBAQCAtMjM3MSw3ICsy
NDE5LDcgQEAgc3RhdGljIHN0cnVjdCBjbGtfcmVnbWFwIGd4YmJfY3RzX2VuY3Bfc2VsID0gewo+
ICAJLmRhdGEgPSAmKHN0cnVjdCBjbGtfcmVnbWFwX211eF9kYXRhKXsKPiAgCQkub2Zmc2V0ID0g
SEhJX1ZJRF9DTEtfRElWLAo+ICAJCS5tYXNrID0gMHhmLAo+IC0JCS5zaGlmdCA9IDI0LAo+ICsJ
CS5zaGlmdCA9IDIwLAo+ICAJCS50YWJsZSA9IGd4YmJfY3RzX3BhcmVudHNfdmFsX3RhYmxlLAo+
ICAJfSwKPiAgCS5ody5pbml0ID0gJihzdHJ1Y3QgY2xrX2luaXRfZGF0YSl7CgpbU2V2ZXJpdHk6
IEhpZ2hdCldhcyB0aGlzIGNoYW5nZSB0byBneGJiX2N0c19lbmNwX3NlbC5kYXRhLnNoaWZ0IGFj
Y2lkZW50YWw/CgpJdCByZXZlcnRzIGViZmZkOWZmYWMyYyAoImNsazogbWVzb246IGd4YmI6IGZp
eCBFTkNQIGNsb2NrIHNlbGVjdGlvbiIpLApjYXVzaW5nIGN0c19lbmNwX3NlbCB0byBhY2Nlc3Mg
dGhlIEVOQ1QgY2xvY2sgc2VsZWN0b3IgYXQgYml0cyBbMjM6MjBdIG9mCkhISV9WSURfQ0xLX0RJ
ViBpbnN0ZWFkIG9mIHRoZSBFTkNQIGNsb2NrIHNlbGVjdG9yIGF0IGJpdHMgWzI3OjI0XS4KCi0t
IApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAy
NjEyMDEtbWVzb25fcmVmYWN0b3Jfbi12My0wLWY4NWE0NDYwZmQ4MEBhbWxvZ2ljLmNvbT9wYXJ0
PTcKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4
LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
