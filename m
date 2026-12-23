Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35147606A31A
	for <linux-amlogic@archiver.kernel.org>; Wed, 23 Dec 2026 02:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f11nevdz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GikX5jEL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sbbjkYOenPjrCt4Sy+eb/RJ5eAR9coBVDjBk7buByQQ=; b=f11nevdzfnGKKsrmEphF7XQGEN
	LVdpmQQfN98VYHao/WHDpLB5sWmPJam/Aa/ONaUzdoJqBjqrsEldyfr1KfYkKzHCD6aVY4B+cixhK
	vh8tgaBmIEq5vHMsSQls328vuz/ChHEufaXQXc1bSOqxLzu2c2RPsRWGtyfL/9lbCEVAWdiPUKV2a
	//BXfEr2kXfC4VW0l9aTrKj3wmHmfPnA6lIPmTwJIlhpAEoWNjmZgoKvGEA7woquFRbnL/lnVidL3
	bYDk2f7OGFLQ8VWKf2oRzz/wli70aHnznDA+3Xs+5APuS7XyjFydShi39bglUl8LyTZQlqq6wpY/K
	LzC3C1/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgC5x-0000000By60-082R;
	Wed, 23 Dec 2026 02:28:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgC5v-0000000By5m-0bcJ
	for linux-amlogic@lists.infradead.org;
	Wed, 23 Dec 2026 02:28:47 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 76DD543A47;
	Wed, 23 Dec 2026 02:28:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F4F61F000D9;
	Wed, 23 Dec 2026 02:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797992926;
	bh=dSw4TQuaLcRLqBYk+jUYwUuf8noP0MfvrtYerb40I8Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GikX5jELOEckL4tfECXoulxunxvx2g40nxwD5O2NZx4o5IXbkJuwiYX4YoLI3D6dx
	 WwFGUr8ET9m2nJ3MUAmAmaDdovkxmzUBKnFRF5/oIdcQNOdcyKSj7koqN6rMqixrYU
	 344RA4pUQcMD2f5G1SI81GfWTRUWCzDJDz7BffNFUY0qhxARmtmN6CIsG0qZzeWqlG
	 kW0rnWnZA2Iz6dzFGoOlTiFA32181qtbeN83LSmLQn0SpJdeYtKqulMp/qN2vIeZDA
	 AG0fFhurIetOsXls9UyDK/ZH/gylPFbG8DctaArNNcqVdDNs9rX8HloPaoB/dxCD1m
	 2kR9xiq+VvWEg==
Message-ID: <sashiko-outbox-285271@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 2/2] thermal: amlogic: Add support for A9 thermal
 controller
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261223-a9-thermal-v7-2-c0caca5835c9@amlogic.com>
References: <20261223-a9-thermal-v7-0-c0caca5835c9@amlogic.com>
 <20261223-a9-thermal-v7-2-c0caca5835c9@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 02:28:44 +0000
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gdGhlcm1hbDogYW1sb2dp
YzogcHJlbWF0dXJlIG1hc2sgaW4KICBhbWxvZ2ljX3RoZXJtYWxfbWlsbGljZWxzaXVzX3RvX2Nv
ZGUoKQotLQoKY29tbWl0IDk0NWU4ZjFmMzcyYWYxNWNlODU3MWQ0YzMwOTI0ZWMzMThjYmI4ZDIK
QXV0aG9yOiBYaWFud2VpIFpoYW8gPHhpYW53ZWkuemhhb0BhbWxvZ2ljLmNvbT4KCnRoZXJtYWw6
IGFtbG9naWM6IEFkZCBzdXBwb3J0IGZvciBBOSB0aGVybWFsIGNvbnRyb2xsZXIKClRoaXMgY29t
bWl0IGFkZHMgc3VwcG9ydCBmb3IgdGhlIEFtbG9naWMgQTkgdGhlcm1hbCBjb250cm9sbGVyLCBp
bmNsdWRpbmcKaXRzIGNhbGlicmF0aW9uIHBhcmFtZXRlcnMgYW5kIGhhcmR3YXJlIG92ZXItdGVt
cGVyYXR1cmUgcmVzZXQKY29uZmlndXJhdGlvbi4KCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvdGhl
cm1hbC9hbWxvZ2ljX3RoZXJtYWwuYyBiL2RyaXZlcnMvdGhlcm1hbC9hbWxvZ2ljX3RoZXJtYWwu
Ywo+IGluZGV4IDg5NzFjNTMwNGU1ZGQuLjgxYTU3MTAzMjk2MjIgMTAwNjQ0Cj4gLS0tIGEvZHJp
dmVycy90aGVybWFsL2FtbG9naWNfdGhlcm1hbC5jCj4gKysrIGIvZHJpdmVycy90aGVybWFsL2Ft
bG9naWNfdGhlcm1hbC5jCgpbIC4uLiBdCgo+IEBAIC0xMzksNiArMTUzLDU2IEBAIHN0YXRpYyBp
bnQgYW1sb2dpY190aGVybWFsX2NvZGVfdG9fbWlsbGljZWxzaXVzKHN0cnVjdCBhbWxvZ2ljX3Ro
ZXJtYWwgKnBkYXRhLAo+ICAJcmV0dXJuIHRlbXA7Cj4gIH0KPiAgCj4gKy8qCj4gKyAqIENhbGN1
bGF0ZSBhIHRlbXBlcmF0dXJlIGNvZGUgZnJvbSBhIHRlbXBlcmF0dXJlIHZhbHVlIC4KPiArICog
VGhlIHVuaXQgb2YgdGhlIHRlbXBlcmF0dXJlIGlzIGRlZ3JlZSBtaWxsaUNlbHNpdXMuCj4gKyAq
Lwo+ICtzdGF0aWMgdTMyIGFtbG9naWNfdGhlcm1hbF9taWxsaWNlbHNpdXNfdG9fY29kZShzdHJ1
Y3QgYW1sb2dpY190aGVybWFsICpwZGF0YSkKPiArewo+ICsJY29uc3Qgc3RydWN0IGFtbG9naWNf
dGhlcm1hbF9zb2NfY2FsaWJfZGF0YSAqcGFyYW0gPQo+ICsJCQkJCXBkYXRhLT5kYXRhLT5jYWxp
YnJhdGlvbl9wYXJhbWV0ZXJzOwo+ICsJaW50IG1pbGxpY2Vsc2l1cyA9IHBkYXRhLT5kYXRhLT5y
ZXNldF90ZW1wOwo+ICsKPiArCXM2NCBmYWN0b3IsIHVwdGF0LCB1ZWZ1c2U7Cj4gKwl1MzIgdGVt
cF9jb2RlOwo+ICsKPiArCXVlZnVzZSA9IHBkYXRhLT50cmltX2luZm8gJiBUU0VOU09SX1RSSU1f
U0lHTl9NQVNLID8KPiArCQkJICAgICB+KHBkYXRhLT50cmltX2luZm8gJiBUU0VOU09SX1RSSU1f
VEVNUF9NQVNLKSArIDEgOgo+ICsJCQkgICAgIChwZGF0YS0+dHJpbV9pbmZvICYgVFNFTlNPUl9U
UklNX1RFTVBfTUFTSyk7Cj4gKwo+ICsJZmFjdG9yID0gcGFyYW0tPkIgKyBkaXZfczY0KG1pbGxp
Y2Vsc2l1cywgMTAwKTsKPiArCWZhY3RvciA9IEJJVCgxNikgKiBmYWN0b3I7Cj4gKwlmYWN0b3Ig
PSBkaXZfczY0KGZhY3RvciwgcGFyYW0tPkEpOwo+ICsJZmFjdG9yID0gZmFjdG9yIC0gdWVmdXNl
Owo+ICsKPiArCXVwdGF0ID0gcGFyYW0tPm4gKiBmYWN0b3I7Cj4gKwl1cHRhdCA9IGRpdl9zNjQo
dXB0YXQsIEJJVCgxNikpOwo+ICsJdXB0YXQgPSBwYXJhbS0+bSAtIHVwdGF0Owo+ICsKPiArCWZh
Y3RvciA9IGZhY3RvciAqIDEwMDsKPiArCWlmICh1cHRhdCA8PSAwKQo+ICsJCXJldHVybiBUU0VO
U09SX1RFTVBfTUFTSzsKPiArCj4gKwlmYWN0b3IgPSBkaXZfczY0KGZhY3RvciwgdXB0YXQpOwo+
ICsJdGVtcF9jb2RlID0gKChmYWN0b3IgPj4gVFNFTlNPUl9DQUxJQl9TSElGVCkgJiBUU0VOU09S
X1RFTVBfTUFTSykgKyBUU0VOU09SX0NBTElCX09GRlNFVDsKPiArCWlmICh0ZW1wX2NvZGUgPiBU
U0VOU09SX1RFTVBfTUFTSykKPiArCQlyZXR1cm4gVFNFTlNPUl9URU1QX01BU0s7Cj4gKwo+ICsJ
cmV0dXJuIHRlbXBfY29kZTsKPiArfQoKW1NldmVyaXR5OiBNZWRpdW1dCkNhbiBtYXNraW5nIGZh
Y3RvciB3aXRoIFRTRU5TT1JfVEVNUF9NQVNLIGJlZm9yZSBib3VuZHMgY2hlY2tpbmcgd3JhcAp0
ZW1wX2NvZGUgYW5kIGRlZmVhdCB0aGUgY2xhbXA/CgpJZiB1ZWZ1c2UgaXMgbGFyZ2UgZW5vdWdo
IHRvIG1ha2UgZmFjdG9yIG5lZ2F0aXZlLCBtYXNraW5nCihmYWN0b3IgPj4gVFNFTlNPUl9DQUxJ
Ql9TSElGVCkgd2l0aCBUU0VOU09SX1RFTVBfTUFTSyB3cmFwcyBpdCB0byBhCm5lYXItbWF4aW11
bSBjb2RlLiAgVGhhdCBwcm9ncmFtcyBhIG5lYXItbWF4aW11bSB0aHJlc2hvbGQgaW50bwpUU0VO
U09SX0NGR19SRUcyX1JFQk9PVF9DT0RFLCBkZWZlYXRpbmcgb3Zlci10ZW1wZXJhdHVyZSByZXNl
dCBwcm90ZWN0aW9uLgoKSWYgKGZhY3RvciA+PiBUU0VOU09SX0NBTElCX1NISUZUKSBleGNlZWRz
IFRTRU5TT1JfVEVNUF9NQVNLLCB0aGUgbWFzawpzdHJpcHMgdGhlIHVwcGVyIGJpdHMgYmVmb3Jl
IHRoZSB0ZW1wX2NvZGUgPiBUU0VOU09SX1RFTVBfTUFTSyBjaGVjay4gIEFuCm92ZXJmbG93ZWQg
dmFsdWUgdGhlbiB3cmFwcyBpbnRvIGEgbG93IHRocmVzaG9sZCwgcmlza2luZyBzcHVyaW91cyBy
ZXNldHMuCgpDbGFtcGluZyBmYWN0b3IgYWdhaW5zdCAwIGFuZCBjb21wYXJpbmcgdGhlIHVubWFz
a2VkIHNoaWZ0ZWQgdmFsdWUgcGx1cwpUU0VOU09SX0NBTElCX09GRlNFVCB0byBUU0VOU09SX1RF
TVBfTUFTSyBhdm9pZHMgYm90aCB3cmFwcy4gIElmIG5lZ2F0aXZlCnZhbHVlcyBjbGFtcCB0byAw
LCBhbWxvZ2ljX3RoZXJtYWxfZW5hYmxlKCkgYW5kIGFtbG9naWNfdGhlcm1hbF9kaXNhYmxlKCkK
c2hvdWxkIGNoZWNrIGRhdGEtPmRhdGEtPnJlc2V0X3RlbXAgcmF0aGVyIHRoYW4gZGF0YS0+cmVz
ZXRfdGVtcF9jb2RlLgoKLS0gClNhc2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5k
ZXYvIy9wYXRjaHNldC8yMDI2MTIyMy1hOS10aGVybWFsLXY3LTAtYzBjYWNhNTgzNWM5QGFtbG9n
aWMuY29tP3BhcnQ9MgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=
