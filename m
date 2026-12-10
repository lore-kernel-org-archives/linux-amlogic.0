Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D1A606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 06:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=la4FWXbV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LN7c5OFl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=07T2T3rysEinXuaISrmEZaBPoQUp2P7WItKNn2nkick=; b=la4FWXbVx8NIEqH+VKQIMbR8c7
	WgaOih/vTn9zmVnTBUz5UDtqbicRGbmLvNoJoJOH80r2wuP7pld50p04SlmOyM6KYwvMLX/GbOnqg
	vSsCk0Kz75IDrjPTNE8OU+qEH4Tz40gS59+OMck5hNejhj+Xi6KHjtA4Hnig6tRKVz5t5LcTYKFjj
	k6fgOa+XdS78zHdSr0BBQwpvQ16KMzTxbilbT9ZpXhawYtgQ9vFCz2jcmPjy/I5kPNq/1RMXl3Fl4
	2pcWX8JB3cKgiS26HLfDNp9iT3GPTuyGCXw7yk9OqTWoFfLOBkGYGQ08FT0j/oWvmUfHV0YyzdJri
	i0/0WC0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXKg-0000000DwVQ-17Zs;
	Thu, 10 Dec 2026 06:08:46 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbXKf-0000000DwVJ-0Hvy
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 06:08:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D30DA602C3;
	Thu, 10 Dec 2026 06:08:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F24C1F00936;
	Thu, 10 Dec 2026 06:08:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796882923;
	bh=t5zi/tKCBBUGx5nc6KrBYSDZ4D87yMMjypiccTNjEhs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LN7c5OFlwwBj+29Smk9/IBQFCLaHftT9rfoF2kci573wb0kDQpQ+bFfijNcP4Q2tu
	 20ZcapvOTwQ32DddY6ko0jBdkFtTUSgYzO6nuLrn/ai22Mkuhyo2QHdmD1dKweWmrJ
	 Kou4DKhRIwWp4CFE3110Sg7HMcTq+pKwDHIur+oNGBDsz9S1kN8MZj7xwWVNuxLn3X
	 T9YQN56j9anv7jkp5TScIiXYeGj2mgxGAecD2BmHjtW+pFVfBufBVN3wTLgDuiRNSs
	 k3rF5M7RYl9+trhLXIekrdNs6muc5QO3I8K2yk05oJFVmjDSTcW27HvYuFVrMxKpvj
	 NtZvL/GSd501w==
Message-ID: <sashiko-outbox-260298@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] arm64: dts: amlogic: c3: Add tempsensor
 controller node
To: "Xianwei Zhao" <xianwei.zhao@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
In-Reply-To: <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
References: <20261210-c3-thermal-v4-0-ed58dd074bd0@amlogic.com>
 <20261210-c3-thermal-v4-2-ed58dd074bd0@amlogic.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 06:08:42 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0hpZ2hdIGFybTY0OiBkdHM6IGFtbG9n
aWM6IGMzOiB0aGVybWFsIHNlbnNvciBsYWNrcyB0aGVybWFsLXpvbmVzIGFuZAogIHBoYW5kbGUg
bGFiZWwKLS0KCmNvbW1pdCAxOGI4OWExNTQ5MWE0NjZkYmM5NzBkZWJhNDBiOTRkNDc1NmI0ZTY0
CkF1dGhvcjogWGlhbndlaSBaaGFvIDx4aWFud2VpLnpoYW9AYW1sb2dpYy5jb20+Cgphcm02NDog
ZHRzOiBhbWxvZ2ljOiBjMzogQWRkIHRlbXBzZW5zb3IgY29udHJvbGxlciBub2RlCgpUaGlzIGNv
bW1pdCBhZGRzIHRoZSBDUFUgdGVtcGVyYXR1cmUgc2Vuc29yIG5vZGUgdG8gdGhlIEFtbG9naWMg
QzMgU29DCmRldmljZSB0cmVlIHVzaW5nIHRoZSBhbWxvZ2ljLHQ3LXRoZXJtYWwgZmFsbGJhY2sg
Y29tcGF0aWJsZS4KCj4gZGlmZiAtLWdpdCBhL2FyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9h
bWxvZ2ljLWMzLmR0c2kgYi9hcmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1jMy5k
dHNpCj4gaW5kZXggNGU2NzU3YTU3ZmI5YS4uNzUzNWM3ZGQ0YWE5MCAxMDA2NDQKPiAtLS0gYS9h
cmNoL2FybTY0L2Jvb3QvZHRzL2FtbG9naWMvYW1sb2dpYy1jMy5kdHNpCj4gKysrIGIvYXJjaC9h
cm02NC9ib290L2R0cy9hbWxvZ2ljL2FtbG9naWMtYzMuZHRzaQo+IEBAIC03NTcsNiArNzU3LDE5
IEBAIGNsa2NfcGxsOiBjbG9jay1jb250cm9sbGVyQDgwMDAgewo+ICAJCQkJCSAgICAgICJmaXgi
Owo+ICAJCQl9Owo+ICAKPiArCQkJdGVtcGVyYXR1cmUtc2Vuc29yQDIwMDAwIHsKPiArCQkJCWNv
bXBhdGlibGUgPSAiYW1sb2dpYyxjMy1jcHUtdGhlcm1hbCIsCj4gKwkJCQkJICAgICAiYW1sb2dp
Yyx0Ny10aGVybWFsIjsKPiArCQkJCXJlZyA9IDwweDAgMHgyMDAwMCAweDAgMHg1MD47Cj4gKwkJ
CQlpbnRlcnJ1cHRzID0gPEdJQ19TUEkgMzAgSVJRX1RZUEVfTEVWRUxfSElHSD47Cj4gKwkJCQlj
bG9ja3MgPSA8JmNsa2NfcGVyaXBocyBDTEtJRF9TWVNfVFNfUExMPiwgPCZjbGtjX3BlcmlwaHMg
Q0xLSURfVFM+Owo+ICsJCQkJY2xvY2stbmFtZXMgPSAiYnVzIiwgImNvcmUiOwo+ICsJCQkJYXNz
aWduZWQtY2xvY2tzID0gPCZjbGtjX3BlcmlwaHMgQ0xLSURfVFM+Owo+ICsJCQkJYXNzaWduZWQt
Y2xvY2stcmF0ZXMgPSA8NTAwMDAwPjsKPiArCQkJCWFtbG9naWMsc2VjdXJlLW1vbml0b3IgPSA8
JnNtIDE+Owo+ICsJCQkJI3RoZXJtYWwtc2Vuc29yLWNlbGxzID0gPDA+Owo+ICsJCQl9OwoKW1Nl
dmVyaXR5OiBIaWdoXQpXaWxsIGFtbG9naWNfdGhlcm1hbF9wcm9iZSgpIGFsd2F5cyBmYWlsIHdp
dGggLUVOT0RFViBmb3IKdGVtcGVyYXR1cmUtc2Vuc29yQDIwMDAwPwoKVGhlIG5vZGUgaXMgZW5h
YmxlZCBieSBkZWZhdWx0LCBidXQgbmVpdGhlciBhbWxvZ2ljLWMzLmR0c2kgbm9yIHRoZSBDMwpi
b2FyZCBkZXZpY2UgdHJlZXMgZGVmaW5lIGEgdGhlcm1hbC16b25lcyBub2RlLiAgYW1sb2dpY190
aGVybWFsX3Byb2JlKCkKY2FsbHMgZGV2bV90aGVybWFsX29mX3pvbmVfcmVnaXN0ZXIoKSAtPiBv
Zl90aGVybWFsX3pvbmVfZmluZCgpLCB3aGljaApyZXR1cm5zIC1FTk9ERVYgYW5kIGFib3J0cyBw
cm9iZSBiZWZvcmUgZW5hYmxpbmcgdGhlIHNlbnNvci4KClRoZSBub2RlIGFsc28gaGFzIG5vIHBo
YW5kbGUgbGFiZWwsIHByZXZlbnRpbmcgYW1sb2dpYy1jMy5kdHNpIG9yIGJvYXJkCmRldmljZSB0
cmVlcyBmcm9tIHJlZmVyZW5jaW5nIGl0IHZpYSB0aGVybWFsLXNlbnNvcnMuICBBZGRpbmcgYSBw
aGFuZGxlCmxhYmVsIGFuZCBhIHRoZXJtYWwtem9uZXMgbm9kZSAob3IgZGlzYWJsaW5nIHRoZSBu
b2RlIHVudGlsIGJvYXJkcyBkZWZpbmUKb25lKSB3b3VsZCBhbGxvdyB0aGUgc2Vuc29yIHRvIHBy
b2JlIGNsZWFubHkuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRl
di8jL3BhdGNoc2V0LzIwMjYxMjEwLWMzLXRoZXJtYWwtdjQtMC1lZDU4ZGQwNzRiZDBAYW1sb2dp
Yy5jb20/cGFydD0yCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJh
ZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1hbWxvZ2ljCg==
