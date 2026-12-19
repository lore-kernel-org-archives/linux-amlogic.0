Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 657C1606A32D
	for <linux-amlogic@archiver.kernel.org>; Sat, 19 Dec 2026 06:36:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iT2FWYwn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iKtWI+cW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Brvm0Yp0m886urfgMmPQQg3jOcFlVD4vKxA3cmuk7G8=; b=iT2FWYwne3x8rvDTxhypc92L+2
	vTLAY/O2et+7yYpVRkZ+n7pvTZWxfdHbG+1CQfSPmvwNarKWAUHeQPQ+PkadojszLv6FWwyE3JqrB
	cv60epZiQQRuooIb0EYP/mQKW9sGTDW/PPZ0yqcat9JNxKmvBgfsA7YL0i+O8KkM0gbS+R39Z6FRY
	hynbTDpQqZTv48N92iZ1SxHTTcRC90zHpLm4aBaQLWX2nXusJjiIIm5KZKuhUQ8xQbrdzzlQMhCgq
	JIthrgR4lGQCeumjqnKrp2LCvkInynAg5levdN1FedKwhPs2Hl2lyU3UzRuPWdcRsNj6w3xjTtBZj
	VcEcrTQw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo3Q-00000004EJq-3ALh;
	Sat, 19 Dec 2026 06:36:28 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeo3O-00000004EJf-0mWo
	for linux-amlogic@lists.infradead.org;
	Sat, 19 Dec 2026 06:36:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 58B7E60093;
	Sat, 19 Dec 2026 06:36:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB0CD1F000D9;
	Sat, 19 Dec 2026 06:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662185;
	bh=fFMeF5DAo0xrNz1Yj9cWgc6nv2Iia5dNy7UoWo8kHLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iKtWI+cWsnTehmdIpUT1lLszzn6KvosnlgmSp/fQ4izNwZLHqo6BQhgTlLMgJ//Qs
	 IOaYm1NcDiIWK7pwIq8LD7HLfo8carcX0QGyRLJaddLUEDMJW0rvHTvDLZpjembU+b
	 LBowDpGARIp0gDTETftd8VofhlkBw9sZQxrd/MVTKzNgwa56eudg4LhQRetc+uxxvj
	 1gcNuQbCKGvyKEjhtWXvDGrm2yAyxddVpRACmgtEbNm5M9jqAvuhkIzfrzNsjrqKjM
	 DoBCmURDSFj2nWxG3DjfC+IC6r6o1mwtGClxWdZNdNB54tJnBLvadlfrWf7xlSIERw
	 kg7wdlqSX6KTw==
Message-ID: <sashiko-outbox-279118@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: "Igor Velkov" <iav@iav.lv>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org, neil.armstrong@linaro.org
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 06:36:24 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gUENJOiBtZXNvbjogTDBz
IGV4aXQgbGF0ZW5jeSB1bmRlci1yZXBvcnRlZCBmb3IgR2VuMSB3aXRoIDI1NQogIE5fRlRTCi0t
Cgpjb21taXQgMmNkZWU4N2E5YjdkZmI1MWUwMTcxMDNmYjhlYjc4NWU3NGJmZTgwOApBdXRob3I6
IElnb3IgVmVsa292IDxpYXZAaWF2Lmx2PgoKUENJOiBtZXNvbjogUmFpc2UgTl9GVFMgYW5kIGFk
dmVydGlzZSB0aGUgbWF0Y2hpbmcgTDBzIGV4aXQgbGF0ZW5jeQoKVGhpcyBwYXRjaCBzZXRzIEdl
bjEgYW5kIEdlbjIgTl9GVFMgdG8gMjU1IGluIG1lc29uX3BjaWVfcHJvYmUoKSBhbmQKdXBkYXRl
cyBQQ0lfRVhQX0xOS0NBUF9MMFNFTCBpbiBtZXNvbl9zZXRfbDBzX2V4aXRfbGF0ZW5jeSgpIHRv
IGFkdmVydGlzZQphbiBMMHMgZXhpdCBsYXRlbmN5IG9mIDIgdXMgdG8gNCB1cy4KCj4gZGlmZiAt
LWdpdCBhL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1tZXNvbi5jIGIvZHJpdmVycy9w
Y2kvY29udHJvbGxlci9kd2MvcGNpLW1lc29uLmMKPiBpbmRleCBmY2ZkZDAzMmQ5MjU2Li4zN2Qz
YTY3ODBiOTM3IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1t
ZXNvbi5jCj4gKysrIGIvZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpLW1lc29uLmMKPiBA
QCAtMjg3LDYgKzI4NywyMiBAQCBzdGF0aWMgdm9pZCBtZXNvbl9zZXRfbWF4X3JkX3JlcV9zaXpl
KHN0cnVjdCBtZXNvbl9wY2llICptcCwgaW50IHNpemUpCj4gIAlkd19wY2llX3dyaXRlbF9kYmko
cGNpLCBvZmZzZXQgKyBQQ0lfRVhQX0RFVkNUTCwgdmFsKTsKPiAgfQo+ICAKPiArc3RhdGljIHZv
aWQgbWVzb25fc2V0X2wwc19leGl0X2xhdGVuY3koc3RydWN0IG1lc29uX3BjaWUgKm1wKQo+ICt7
Cj4gKwlzdHJ1Y3QgZHdfcGNpZSAqcGNpID0gJm1wLT5wY2k7Cj4gKwl1OCBvZmZzZXQgPSBkd19w
Y2llX2dldF9wY2llX2NhcChwY2kpOwo+ICsJdTMyIHZhbDsKPiArCj4gKwlkd19wY2llX2RiaV9y
b193cl9lbihwY2kpOwo+ICsKPiArCS8qIDJ1cyB0byA0dXM6IDI1NSBGVFMgdGFrZSAydXMgYXQg
NSBHVC9zICovCj4gKwl2YWwgPSBkd19wY2llX3JlYWRsX2RiaShwY2ksIG9mZnNldCArIFBDSV9F
WFBfTE5LQ0FQKTsKPiArCUZJRUxEX01PRElGWShQQ0lfRVhQX0xOS0NBUF9MMFNFTCwgJnZhbCwg
MHg2KTsKPiArCWR3X3BjaWVfd3JpdGVsX2RiaShwY2ksIG9mZnNldCArIFBDSV9FWFBfTE5LQ0FQ
LCB2YWwpOwo+ICsKPiArCWR3X3BjaWVfZGJpX3JvX3dyX2RpcyhwY2kpOwo+ICt9CgpbU2V2ZXJp
dHk6IE1lZGl1bV0KRG9lcyBhZHZlcnRpc2luZyAweDYgKDIgdXMgdG8gbGVzcyB0aGFuIDQgdXMp
IGZvciBQQ0lfRVhQX0xOS0NBUF9MMFNFTAp1bmRlci1yZXBvcnQgdGhlIEwwcyBleGl0IGxhdGVu
Y3kgYXQgR2VuMSAoMi41IEdUL3MpPwoKbWVzb25fcGNpZV9wcm9iZSgpIGFsc28gc2V0cyBwY2kt
Pm5fZnRzWzBdID0gMjU1IGZvciBHZW4xLiAgV2l0aCA4Yi8xMGIKZW5jb2RpbmcgKDQwIFVJIHBl
ciBGVFMgb3JkZXJlZCBzZXQpLCAyNTUgRlRTIHRha2UgNC4wOCB1cyBhdCAyLjUgR1QvcwpiZWZv
cmUgZWxlY3RyaWNhbCBpZGxlIGV4aXQgYW5kIHN5bWJvbCBsb2NrLCB3aGljaCBleGNlZWRzIDQg
dXMgYW5kCnJlcXVpcmVzIGVuY29kaW5nIDB4NyAobW9yZSB0aGFuIDQgdXMpLgoKT24gYSBHZW4x
IGxpbmsgd2l0aCBhbiBlbmRwb2ludCB3aG9zZSBhY2NlcHRhYmxlIEwwcyBleGl0IGxhdGVuY3kg
aXMgNCB1cwooUENJX0VYUF9ERVZDQVBfTDBTID09IDB4NiksIHBjaWVfYXNwbV9jaGVja19sYXRl
bmN5KCkgc2VlcyBib3RoIGFzIDQwOTYgbnMKYW5kIGxlYXZlcyB1cHN0cmVhbSBMMHMgZW5hYmxl
ZCBkZXNwaXRlIHRoZSBleGl0IGxhdGVuY3kgZXhjZWVkaW5nIHRoZQplbmRwb2ludCBidWRnZXQs
IHJpc2tpbmcgcmVwbGF5IHRpbWVvdXRzIG9yIGxpbmsgaW5zdGFiaWxpdHkuCgpBZHZlcnRpc2lu
ZyAweDcgaW4gUENJX0VYUF9MTktDQVBfTDBTRUwgb3IgbG93ZXJpbmcgcGNpLT5uX2Z0c1swXSBz
byB0b3RhbApHZW4xIEwwcyBleGl0IGxhdGVuY3kgc3RheXMgdW5kZXIgNCB1cyB3b3VsZCBrZWVw
IHRoZSBhZHZlcnRpc2VkIGxhdGVuY3kKYWNjdXJhdGUgZm9yIGJvdGggc3BlZWRzLgoKLS0gClNh
c2hpa28gQUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIx
OS1iNC1wY2ktbWVzb24tbi1mdHMtdjEtMS02NTk4NWVmODExYzNAaWF2Lmx2P3BhcnQ9MQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dp
YyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
