Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2A0606A327
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:36:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LTOtXSnM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d67Z2ExB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QZAhjxoQKuDgvf4RuY2YDAgSgY2XrRcfRtgnbiKq9C4=; b=LTOtXSnMGY2/P9ur2X9zVg6u6j
	gL099dVN/j76e7aaly0Z7HCjjNstIOxjiRrv2AcBQs1pNdPVpZPbd4FLff3J+YkyiyYvooeNG8j9j
	6OveVXSsi0WKqfbdfwrMp91uc7FRrsVdAX1Lh9u0mAh/YAF0bhHZThUlp/4cps9AUFgHyZgHVf+co
	SY/olHMSVhZ8jYPDZ1hQVHy8wxLc7huMGe3tci8ZIxSWDulFHwQzRBfHxz7DJgrMNupLearNWRmDa
	aFmhvnkoqCgXHt/qzy2QpdaStlRFCAJ6wC/qs97S08Yz5D+GQGOxwithmaDzq4y7eW+RaGzRa8p3g
	77HBOHVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchsd-00000004l6U-27pk;
	Sun, 13 Dec 2026 11:36:39 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchsc-00000004l5X-0K1j;
	Sun, 13 Dec 2026 11:36:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 39BA660116;
	Sun, 13 Dec 2026 11:36:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 709811F00936;
	Sun, 13 Dec 2026 11:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161796;
	bh=Lfz6GlpyKIyooEEvxFmOAGyiPQ3ctTvWHAmjTm6zIGs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=d67Z2ExBg65PlrKWtyvh3W6x58PHqofvjhAfxQpUmovvbLPe4if58q6dNUjLUGYNn
	 nj2NVrQN4nUCVS/ZSI8V7pyF22SMNX+Zmc0tNOV22lF37/wphpQaPoWC7XafCf96+p
	 YZpBj0UtRmVaKrrJuaPxVirn5npSyBI/fwyaX1ZzLbmxX28phZhrF2qq/OEjijYHzt
	 2uTTxQjmBa15X1r2s6SxUhltcuIhFbtmaq/ahNWCDD7EJRXj7u0lgtYPUh6qyIgKip
	 QhF3sYWOBVlc5mq2gQsZYE2VUSbro/z1KaJe5/N3Heze4NZx/Qqfblh5Uyes9vqlEG
	 Ql4O7mMyj80Cg==
Message-ID: <sashiko-outbox-266700@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, linux-clk@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261213112510.961141-5-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
 <20261213112510.961141-5-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 11:36:36 +0000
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
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIHVzYjogeGhjaS1wbGF0
OiB1bmNvbmRpdGlvbmFsIGhvc3QgYmluZCB0byBkdWFsLXJvbGUKICBhbWxvZ2ljLHQ3LXVzYgot
IFtNZWRpdW1dIHVzYjogeGhjaS1wbGF0OiBUNyBVU0IyIFBIWSBub3QgcmVpbml0aWFsaXplZCBi
ZWZvcmUKICB4aGNpX3Jlc3VtZSgpCi0tCgpjb21taXQgN2RkNmI5MDFjZDVmMmM5YTI1YjE0OTEw
OTM5OGNhNTkzMzc3MzRkMwpBdXRob3I6IEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxpbnV4LmNvbT4K
CnVzYjogaG9zdDogeGhjaS1wbGF0OiBhZGQgQW1sb2dpYyBUNyBzdXBwb3J0CgpUaGlzIGNvbW1p
dCBhZGRzIEFtbG9naWMgVDcgc3VwcG9ydCB0byB4aGNpLXBsYXQgYnkgbWF0Y2hpbmcgdGhlCiJh
bWxvZ2ljLHQ3LXVzYiIgY29tcGF0aWJsZSBzdHJpbmcgYW5kIHNldHRpbmcgdGhlIFhIQ0lfTk9f
NjRCSVRfU1VQUE9SVAphbmQgWEhDSV9SRVNFVF9PTl9SRVNVTUUgcXVpcmtzLgoKPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy91c2IvaG9zdC94aGNpLXBsYXQuYyBiL2RyaXZlcnMvdXNiL2hvc3QveGhj
aS1wbGF0LmMKPiBpbmRleCA5NGFiNDVjMTBjMTY4Li4xNTcyNWU1ZTgzMjI4IDEwMDY0NAo+IC0t
LSBhL2RyaXZlcnMvdXNiL2hvc3QveGhjaS1wbGF0LmMKPiArKysgYi9kcml2ZXJzL3VzYi9ob3N0
L3hoY2ktcGxhdC5jCj4gQEAgLTEyMSw2ICsxMjEsMTAgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCB4
aGNpX3BsYXRfcHJpdiB4aGNpX3BsYXRfbWFydmVsbF9hcm1hZGEzNzAwID0gewo+ICAJLnF1aXJr
cyA9IFhIQ0lfUkVTRVRfT05fUkVTVU1FLAo+ICB9Owo+ICAKPiArc3RhdGljIGNvbnN0IHN0cnVj
dCB4aGNpX3BsYXRfcHJpdiB4aGNpX3BsYXRfYW1sb2dpY190NyA9IHsKPiArCS5xdWlya3MgPSBY
SENJX05PXzY0QklUX1NVUFBPUlQgfCBYSENJX1JFU0VUX09OX1JFU1VNRSwKPiArfTsKCltTZXZl
cml0eTogTWVkaXVtXQpDYW4geGhjaV9yZXN1bWUoKSByZXNldCBhbmQgc3RhcnQgdGhlIGNvbnRy
b2xsZXIgYmVmb3JlIHRoZSBUNyBVU0IyIFBIWQppcyByZWluaXRpYWxpemVkPwoKRHVyaW5nIHN5
c3RlbSBzdXNwZW5kLCBoY2RfYnVzX3N1c3BlbmQoKSBleGl0cyB0aGUgUEhZIHZpYQpwaHlfbWVz
b25fZzEyYV91c2IyX2V4aXQoKSwgd2hpY2ggcHVsc2VzIHJlc2V0IGFuZCBkaXNhYmxlcyBpdHMg
Y2xvY2ssCmFuZCBnZW5wZCBwb3dlcnMgb2ZmIFBXUkNfVDdfVVNCX0NPTUIuICBPbiByZXN1bWUs
IHRoZSBwYXJlbnQgcGxhdGZvcm0KZGV2aWNlIHJ1bnMgeGhjaV9wbGF0X3Jlc3VtZV9jb21tb24o
KSAtPiB4aGNpX3Jlc3VtZSgpIGJlZm9yZSB0aGUgY2hpbGQKcm9vdCBodWIncyBoY2RfYnVzX3Jl
c3VtZSgpIGNhbGxzIHVzYl9waHlfcm9vdGh1Yl9yZXN1bWUoKS4KCldpdGggWEhDSV9SRVNFVF9P
Tl9SRVNVTUUgYW5kIG5vIHJlc3VtZV9xdWlyaywgeGhjaV9yZXN1bWUoKSBydW5zCnhoY2lfcmVz
ZXQoKSwgeGhjaV9pbml0KCksIGFuZCB4aGNpX3J1bigpIC0+IHhoY2lfc3RhcnQoKSB3aGlsZSB0
aGUgUEhZCmlzIHN0aWxsIHVuaW5pdGlhbGl6ZWQgYW5kIHVuY2xvY2tlZC4gIEFzIG5vdGVkIGlu
IGNvbW1pdCAicGh5OiBhbWxvZ2ljOgpwaHktbWVzb24tZzEyYS11c2IyOiBhZGQgVDcgc3VwcG9y
dCIsIGFuIHVucmVhZHkgVDcgVVNCMiBQSFkgY2FuIGNhdXNlCnhoY2lfc3RhcnQoKSB0byB0aW1l
IG91dCB3aXRoIC1FTk9ERVYuCgpBbHNvLCBpZiB3YWtldXAgb3IgcnVudGltZSBQTSBpcyBlbmFi
bGVkIHZpYSBzeXNmcywgUFdSQ19UN19VU0JfQ09NQgpzdGlsbCBwb3dlcnMgb2ZmIChubyBHRU5Q
RF9GTEFHX0FDVElWRV9XQUtFVVApLCB3aGlsZQp1c2JfcGh5X3Jvb3RodWJfcmVzdW1lKCkgb3Ig
aGNkX2J1c19yZXN1bWUoKSBza2lwcyBQSFkgaW5pdCwgbGVhdmluZwpwaHktbWVzb24tZzEyYS11
c2IyICh3aGljaCBoYXMgbm8gcG93ZXJfb24gb3ApIHVuaW5pdGlhbGl6ZWQuCgpbIC4uLiBdCgo+
IEBAIC0xNDgsNiArMTUyLDkgQEAgc3RhdGljIGNvbnN0IHN0cnVjdCBvZl9kZXZpY2VfaWQgdXNi
X3hoY2lfb2ZfbWF0Y2hbXSA9IHsKPiAgCX0sIHsKPiAgCQkuY29tcGF0aWJsZSA9ICJicmNtLGJj
bTc0NDUteGhjaSIsCj4gIAkJLmRhdGEgPSAmeGhjaV9wbGF0X2JyY20sCj4gKwl9LCB7Cj4gKwkJ
LmNvbXBhdGlibGUgPSAiYW1sb2dpYyx0Ny11c2IiLAo+ICsJCS5kYXRhID0gJnhoY2lfcGxhdF9h
bWxvZ2ljX3Q3LAo+ICAJfSwKCltTZXZlcml0eTogTWVkaXVtXQpDYW4geGhjaS1wbGF0IGJpbmQg
YW5kIGRyaXZlIFZCVVMgb24gYW4gImFtbG9naWMsdDctdXNiIiBwb3J0IGNvbmZpZ3VyZWQKd2l0
aCBkcl9tb2RlID0gInBlcmlwaGVyYWwiIChvciBkZWZhdWx0aW5nIHRvICJvdGciKT8KCkRvY3Vt
ZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy91c2IvYW1sb2dpYyx0Ny11c2IueWFtbCByZWZl
cmVuY2VzCnVzYi1kcmQueWFtbCMsIHdoaWNoIGFsbG93cyAiaG9zdCIsICJwZXJpcGhlcmFsIiwg
YW5kICJvdGciIChkZWZhdWx0aW5nCnRvICJvdGciKS4gIE5laXRoZXIgeGhjaV9nZW5lcmljX3Bs
YXRfcHJvYmUoKSBub3IgeGhjaV9wbGF0X3Byb2JlKCkKY2hlY2tzIHVzYl9nZXRfZHJfbW9kZSgp
LgoKV2hlbiBwcm9iZWQgb24gYSBwZXJpcGhlcmFsIHBvcnQsIHVzYl9hZGRfaGNkKCkgY2FsbHMK
dXNiX3BoeV9yb290aHViX2luaXQoKSAtPiBwaHlfbWVzb25fdDdfdXNiMl9wb3J0X2luaXQoKSwg
d2hpY2ggc2V0cwpVMlBfUjBfSE9TVF9ERVZJQ0UgfCBVMlBfUjBfSURfUFVMTFVQIHwgVTJQX1Iw
X0RSVl9WQlVTLCBkcml2aW5nIFZCVVMKYWdhaW5zdCBhbiB1cHN0cmVhbSBob3N0IGFuZCBjb25m
bGljdGluZyB3aXRoIGZ1dHVyZSBEUkQgYmluZGluZy4KClZhbGlkYXRpbmcgdXNiX2dldF9kcl9t
b2RlKCkgYmVmb3JlIHVzYl9hZGRfaGNkKCkgYW5kIHJlZnVzaW5nCnVuc3VwcG9ydGVkIHJvbGVz
IChvciB1c2luZyBhIERSRCBnbHVlIGRyaXZlcikgd291bGQgYXZvaWQgdGhpcy4KCi0tIApTYXNo
aWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTMx
MTI1MTAuOTYxMTQxLTEtdGFudXJlQGxpbnV4LmNvbT9wYXJ0PTQKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0
CmxpbnV4LWFtbG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
