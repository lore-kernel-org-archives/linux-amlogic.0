Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3AB4606A31C
	for <linux-amlogic@archiver.kernel.org>; Sun, 29 Nov 2026 09:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QzEK5xv6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuK3FwCu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LddUiwy9JLuLlVnp8VixJsIJLLcQZU2+bUwdIFKvago=; b=QzEK5xv6YDwze+B4gxoMir7wF/
	oYxD3rX3OUqpJUVJImdX4ybTnSfDka02Oav8AB5Ky5RjH8TUgQd/MBZHaxqxH4LgKrrNBWNyOPcpL
	21MY4GRLKYcDIpBUB3fFJfNas+UWIVf/9LvpbaIPYTnguFuP42NcZm1MRq1ZXLtNxUfo4OSRTA7Wl
	BAaIma1XU8UhUYX1uVTc6ntgbKMtSRUJU5fVLsCfk7N+GlL8mVynAfbzX85g7P0ANhSOw+yvaSl6l
	UzIr4lvBLsFfrH+Rujx88U1TYdcRbm5AaN2HXB/pp8B8PE3MYbgmQ2NhaQ56qLKwG/kCXwHtZcYcd
	W0/DkLWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbH2-00000001lQv-3UV6;
	Sun, 29 Nov 2026 09:32:44 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbH1-00000001lQe-2h7g;
	Sun, 29 Nov 2026 09:32:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A860760D07;
	Sun, 29 Nov 2026 09:32:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9A861F00896;
	Sun, 29 Nov 2026 09:32:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795944762;
	bh=DV+KfdMQgHUdtP5D0GTBOjUIESnHSOyKuAjrxQqapkg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VuK3FwCuDh3dhWPbVBJKbAkRCu6parBoO7xFo2tMfAAUkVSB6mRq1JiODuUUF1Raj
	 bmQMopWOT/KzJowZud74OEW6AXa3MpDNwuAMYTwAuWCczPQg3Pap2FgQeX9P3K3gHf
	 2OIulnC9h/SngYBVO+aI3pwJqGFnq/aYE3Upe2MqRPLG++4vepTNqhDzGQJuO+bmBq
	 Djrp/91TBPafeP6SdvYtLRLFOkr4NcNTklJXAxcBM7i0cvzpriwq1RHfuoB9i9xmjM
	 hQUBap1hh67RQxu1SX13RhvIdw/PVPT8B4Ycf/elbUZOYCWMZgqVLXM7SyUmYRg9Gz
	 5KD+7gJUQ58EQ==
Message-ID: <sashiko-outbox-239464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/9] dt-bindings: usb: add the Amlogic T7 USB controller
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261129092810.146043-4-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
 <20261129092810.146043-4-tanure@linux.com>
Date: Sun, 29 Nov 2026 09:32:41 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHVzYjog
bm9uLWNhbm9uaWNhbCBwcm9wZXJ0eSBvcmRlcmluZyBpbgogIGFtbG9naWMsdDctdXNiLnlhbWwK
LS0KCmNvbW1pdCBjMjJmNDk0NjljNmZkZWNlZGQ0YzZiMjUwODYyZDYwMzJkMTBiYzJiCkF1dGhv
cjogTHVjYXMgVGFudXJlIDx0YW51cmVAbGludXguY29tPgoKZHQtYmluZGluZ3M6IHVzYjogYWRk
IHRoZSBBbWxvZ2ljIFQ3IFVTQiBjb250cm9sbGVyCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZp
Y2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIGR1YWwtcm9sZSBVU0IKY29udHJvbGxlciBv
biB0aGUgQW1sb2dpYyBUNyBTb0MuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2Rldmlj
ZXRyZWUvYmluZGluZ3MvdXNiL2FtbG9naWMsdDctdXNiLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvdXNiL2FtbG9naWMsdDctdXNiLnlhbWwKPiBuZXcgZmlsZSBtb2Rl
IDEwMDY0NAo+IGluZGV4IDAwMDAwMDAwMDAwMDAuLjNlYjU2ZmI1ZmE2YzgKPiAtLS0gL2Rldi9u
dWxsCj4gKysrIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9hbWxvZ2lj
LHQ3LXVzYi55YW1sCj4gQEAgLTAsMCArMSw3OCBAQAoKWyAuLi4gXQoKPiArcHJvcGVydGllczoK
PiArICBjb21wYXRpYmxlOgo+ICsgICAgY29uc3Q6IGFtbG9naWMsdDctdXNiCj4gKwo+ICsgIHJl
ZzoKPiArICAgIG1heEl0ZW1zOiAxCj4gKwo+ICsgIGludGVycnVwdHM6Cj4gKyAgICBtYXhJdGVt
czogMQo+ICsKPiArICBjbG9ja3M6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsKPiArICByZXNldHM6
Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBkZXNjcmlwdGlvbjogVVNCIGJsb2NrIHJlc2V0LCBz
aGFyZWQgYnkgYm90aCBjb250cm9sbGVycwo+ICsgICAgICAtIGRlc2NyaXB0aW9uOiBjb250cm9s
bGVyIHJlc2V0Cj4gKwo+ICsgIHBoeXM6Cj4gKyAgICBtaW5JdGVtczogMQo+ICsgICAgbWF4SXRl
bXM6IDIKPiArCj4gKyAgcGh5LW5hbWVzOgo+ICsgICAgbWluSXRlbXM6IDEKPiArICAgIGl0ZW1z
Ogo+ICsgICAgICAtIGNvbnN0OiB1c2IyLXBoeQo+ICsgICAgICAtIGNvbnN0OiB1c2IzLXBoeQo+
ICsKPiArICBwb3dlci1kb21haW5zOgo+ICsgICAgbWF4SXRlbXM6IDEKPiArCj4gK3JlcXVpcmVk
Ogo+ICsgIC0gY29tcGF0aWJsZQo+ICsgIC0gcmVnCj4gKyAgLSBpbnRlcnJ1cHRzCj4gKyAgLSBj
bG9ja3MKPiArICAtIHJlc2V0cwo+ICsgIC0gcG93ZXItZG9tYWlucwo+ICsgIC0gcGh5cwo+ICsg
IC0gcGh5LW5hbWVzCj4gKwo+ICt1bmV2YWx1YXRlZFByb3BlcnRpZXM6IGZhbHNlCj4gKwo+ICtl
eGFtcGxlczoKPiArICAtIHwKPiArICAgICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9jbG9jay9hbWxv
Z2ljLHQ3LXBlcmlwaGVyYWxzLWNsa2MuaD4KPiArICAgICNpbmNsdWRlIDxkdC1iaW5kaW5ncy9p
bnRlcnJ1cHQtY29udHJvbGxlci9hcm0tZ2ljLmg+Cj4gKyAgICAjaW5jbHVkZSA8ZHQtYmluZGlu
Z3MvcG93ZXIvYW1sb2dpYyx0Ny1wd3JjLmg+Cj4gKwo+ICsgICAgdXNiQGZkZTAwMDAwIHsKPiAr
ICAgICAgICBjb21wYXRpYmxlID0gImFtbG9naWMsdDctdXNiIjsKPiArICAgICAgICByZWcgPSA8
MHhmZGUwMDAwMCAweDgwMDA+Owo+ICsgICAgICAgIGludGVycnVwdHMgPSA8R0lDX1NQSSAxMzAg
SVJRX1RZUEVfRURHRV9SSVNJTkc+Owo+ICsgICAgICAgIGNsb2NrcyA9IDwmY2xrY19wZXJpcGhz
IENMS0lEX1NZU19VU0I+OwoKW1NldmVyaXR5OiBMb3ddClRoaXMgaXNuJ3QgYSBidWcsIGJ1dCB0
aGUgcHJvcGVydHkgb3JkZXIgYWNyb3NzIHByb3BlcnRpZXMsIHJlcXVpcmVkLCBhbmQgdGhlCmV4
YW1wbGUgbm9kZSBkb2VzIG5vdCBmb2xsb3cgdGhlIGNhbm9uaWNhbCBEZXZpY2UgVHJlZSBzZXF1
ZW5jZSAoY29tcGF0aWJsZSwKcmVnLCBjbG9ja3MsIGludGVycnVwdHMsIHBvd2VyLWRvbWFpbnMp
LiAgSW4gYWxsIHRocmVlIHNlY3Rpb25zLCBjbG9ja3MKc2hvdWxkIGNvbWUgYmVmb3JlIGludGVy
cnVwdHMsIGFuZCBpbiBwcm9wZXJ0aWVzLCBwb3dlci1kb21haW5zIHNob3VsZCBmb2xsb3cKaW50
ZXJydXB0cyByYXRoZXIgdGhhbiBjb21pbmcgYWZ0ZXIgcGh5LW5hbWVzLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTEyOTA5Mjgx
MC4xNDYwNDMtMS10YW51cmVAbGludXguY29tP3BhcnQ9MwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
