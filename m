Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4665D606A339
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 10:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lH0qTANa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date
	:From:In-Reply-To:References:MIME-Version:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6KPaQ3l5+Dma6WxkvNIaJ4rP8d+X5fCoI8OGjJsgx2U=; b=lH0qTANaRz4sne9wwRU5FaqgEv
	5jhhHcHOn1MAPc9rHP8XQkwO7urjOnZaRjsHW+04l0jk8n+Lc6TACu+3JCuEx1wtG/6Qqea7E8X0V
	0KTnoeQxysRZ7wv1zn5rfw8tBR4iz0fsSq3sRI7hOD6F+ojCc6SktP8DuGaCKsB013JTiNX30qdFr
	nx94w2ue4Coy8KyIrPzUobIA7nRYF16jqoNzeGOw/u+LkoS4LMliJzARsDKHCE36gJWeWHm2xtaV0
	c7fPQRH+NqWewghii4GCy5p+45I6DtMR04U/wv8FTax+JoYmL21MU7jxnJpre0tEgd0HF6rLGzGA8
	sCMlIMmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8U-0000000APBg-2kad;
	Tue, 22 Dec 2026 10:30:26 +0000
Received: from mail-yw1-f174.google.com ([209.85.128.174])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfx8R-0000000AP9W-2OuX
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 10:30:25 +0000
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f7e93005so5838097b3.1
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 02:30:23 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935422; x=1798540222;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AqyTkl03UdPxkORnd7aQQR5GSM8Ida/GyRc8z1G7NI=;
        b=N9u3pnpMOvf81A9ojW1UeU0QQe9KTACw85C5BcI3NTPgoyjgisFIo8BLfdn1sTLrYb
         oSwIvIia6zCYDym7bEtclnmixOC7h9g1O9RXVwSEsQKs4elMGrZhQMX1HAFyEoys+TiT
         Jogrnh682W9+8OptmwODchNxwapRvp59s6G+BgaIb12OQ3EKi17H+x4UsaPGGV0VQoks
         e6/LEYSXNd+ilzkSjcLMLfyzMp5UR71j/fiAonjkv5QolGjbWLC/RxhnrCDdcbs/Ey7P
         GB6ElHIxy79k1mcJt+UnGovxnts/zKrCU2DKF3V6VvtONQNcI3jKZydqh3m20BtYoctz
         lwhA==
X-Forwarded-Encrypted: i=1; AL+hErG8Wl4ot60MbiLNTAk8amztRIApg1T7N/VyM+elsMljmK5Wkrlj5Pob+h+m0KxW+VHIooFhtbAdHE/WsxlH@lists.infradead.org
X-Gm-Message-State: AB4q+uG8Z5ygq6syqBxeu1cG9P5Mr3RacazVRtzhcUhxz7ELwl6jC0Ne
	1/wAzhIHE3Fn8/ySLSs7KcCnXt6bIzp7IP2TPW46GypiSMRmpNPt0oZbMc36Lzh2gX8=
X-Gm-Gg: AZFdTZfm+L2QKIlLB/CH80TDt6p1XvTJdNioZOAU5QxeDMOiN1VuYdPlBWgWQI9/Dj5
	IJvK5WE8OFj1Fey2EVAtw0BnXNBNesSZOsD+UJe77ni3UUGKZFrix3S0dEI1FzEZhqcfmJXoGbN
	/RevdRVpElqVic4+pzqq+LLUrDsU66xCs/T7jJjAyDEpWEragdo5tw9PzneHzKfD7Q6mntyOwsP
	ATg2ybdcpc9qNGnCf9g/p8clt393gvLVSV8AACHhJ/ntGctdaTvzO3APR/zrPD4Q1mup37oR7Vk
	zMsD119ohEmylmals8cDkbtlsQxg7rdNSzf5ItHqjzk5MtcIhD8kyOYD1ro3mpAOeWQ5z3DZeqy
	a/JRwvnbklEQC7BFcKK2CAhRjM2zlxLbXfQp/xz/g7Bd3f1CYtWDAwt2vjEJ5bSIrKcaAKIlFb0
	XPfyco+lzzgQZmPAeZA15mvfAPdvwJllzKWPkFGOBiL3r5eepDayU4BPdZh+IUhVnr569I87i/J
	7gF+BI/QPIZt9+WxOjX3LlkERl7JpwMbt1n/ULe1zuUacxhBBl0roYGTYm8l42bvHCybYVy8pg1
	SFrBe7lo8L9l2m/KWHg+3rLMZSn6D5lJ+/KyuCL+GnH4I7+5pBIoGDYQgYhDsz/ITXOf1jY3Lru
	KWEc4FgN9F9eh2BXnlGCYtACfE2th+i+lPRBvEE3gtFY5oqrmi1t0V5000ms1wsrATb0hOJzRKW
	FW7AE=
X-Received: by 2002:a05:690c:609:b0:8b9:2061:121e with SMTP id 00721157ae682-8b9206115b7mr1009467b3.18.1797935422085;
        Tue, 22 Dec 2026 02:30:22 -0800 (PST)
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com. [209.85.128.174])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8f67a8c76sm33819657b3.41.2026.12.22.02.30.21
        for <linux-amlogic@lists.infradead.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 02:30:21 -0800 (PST)
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b91abf6b56so2656617b3.2
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 02:30:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHUCpUBJjUxgSp7s+V+rZdJZ8vEeIpMQJjikX/+eRMO60uml8iANKra6K7kGIuuUJ/GJ28pk6u2HRFuUnub@lists.infradead.org
X-Received: by 2002:a05:690e:a45:b0:680:1799:4875 with SMTP id
 956f58d0204a3-6820eb1dec4mr486607d50.39.1797935420905; Tue, 22 Dec 2026
 02:30:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202115324.269132-1-tanure@linux.com>
In-Reply-To: <20261202115324.269132-1-tanure@linux.com>
From: Lucas Tanure <tanure@linux.com>
Date: Tue, 22 Dec 2026 10:30:09 +0000
X-Gmail-Original-Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
X-Gm-Features: Aa3M54pdEAVrUzvSbHmX_XFAobyZRFX4QVy77SQ7tnmgJlquvPFSHhWCkyzHngs
Message-ID: <CAJX_Q+34zQPHvWyYxK4BXLTNe=BS9xm+ONYqX0FqEjETfWnjQw@mail.gmail.com>
Subject: Re: [PATCH] clk: meson: t7: keep the always-on PWM clocks running
To: Neil Armstrong <neil.armstrong@linaro.org>, Jerome Brunet <jbrunet@baylibre.com>, 
	Stephen Boyd <sboyd@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Chuan Liu <chuan.liu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_023023_626014_5D8E3F56 
X-CRM114-Status: GOOD (  16.25  )
X-Spam-Score: -1.0 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: tanure@linux.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCAxMTo1M+KAr0FNIEx1Y2FzIFRhbnVyZSA8dGFudXJlQGxp
bnV4LmNvbT4gd3JvdGU6Cj4KPiBPbiBUNyBib2FyZHMgdGhlIGFsd2F5cy1vbiBQV00gb3V0cHV0
cyBzZXQgdGhlIHN1cHBseSB2b2x0YWdlczogb24gdGhlCj4gS2hhZGFzIFZJTTQgdGhleSBkcml2
ZSBib3RoIENQVSBjbHVzdGVycywgdGhlIFNvQyBjb3JlLCB0aGUgbWVtb3J5LCB0aGUKPiBHUFUg
YW5kIHRoZSBOUFUuCj4KPiBXaGVuIHRoZSBQV00gZHJpdmVyIGlzIGEgbW9kdWxlLCB0aGVzZSBj
bG9ja3MgYXJlIHN0aWxsIHVuY2xhaW1lZCB3aGVuCj4gdGhlIGtlcm5lbCBzd2l0Y2hlcyBvZmYg
dW51c2VkIGNsb2NrcyBhdCBib290LiBFYWNoIFBXTSBvdXRwdXQgdGhlbgo+IGZyZWV6ZXMgaGln
aCBvciBsb3cgYW5kIGl0cyBzdXBwbHkganVtcHMgdG8gaXRzIGxvd2VzdCBvciBoaWdoZXN0Cj4g
dm9sdGFnZS4gQWJvdXQgb25lIGNvbGQgYm9vdCBpbiB0aHJlZSBoYW5ncyBvciBjb3JydXB0cyBt
ZW1vcnkuCj4KPiBLZWVwIHRoZXNlIGNsb2NrcyBydW5uaW5nIGF0IGJvb3QsIGFzIHRoZSBTNCBk
cml2ZXIgYWxyZWFkeSBkb2VzIGZvcgo+IGl0cyBQV00gY2xvY2tzLgo+Cj4gRml4ZXM6IGZhYjRk
NjUxYjU5MiAoImNsazogbWVzb246IHQ3OiBhZGQgdDcgY2xvY2sgcGVyaXBoZXJhbHMgY29udHJv
bGxlciBkcml2ZXIiKQo+IFN1Z2dlc3RlZC1ieTogQ2h1YW4gTGl1IDxjaHVhbi5saXVAYW1sb2dp
Yy5jb20+Cj4gTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsL2IxNmQ4ZjNhLTBmMTIt
NGUwZS05NTBhLTg1NGQyODQ4MTUxOUBhbWxvZ2ljLmNvbS8KPiBTaWduZWQtb2ZmLWJ5OiBMdWNh
cyBUYW51cmUgPHRhbnVyZUBsaW51eC5jb20+Cj4gLS0tCj4gIGRyaXZlcnMvY2xrL21lc29uL3Q3
LXBlcmlwaGVyYWxzLmMgfCAyNCArKysrKysrKysrKystLS0tLS0tLS0tLS0KPiAgMSBmaWxlIGNo
YW5nZWQsIDEyIGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvY2xrL21lc29uL3Q3LXBlcmlwaGVyYWxzLmMgYi9kcml2ZXJzL2Nsay9tZXNvbi90
Ny1wZXJpcGhlcmFscy5jCj4gaW5kZXggMmY0MjllYTg2Nzk2Li4yODc2ZDlhNTQ5OWMgMTAwNjQ0
Cj4gLS0tIGEvZHJpdmVycy9jbGsvbWVzb24vdDctcGVyaXBoZXJhbHMuYwo+ICsrKyBiL2RyaXZl
cnMvY2xrL21lc29uL3Q3LXBlcmlwaGVyYWxzLmMKPiBAQCAtODk5LDM1ICs4OTksMzUgQEAgc3Rh
dGljIFQ3X0NPTVBfR0FURShwd21fZiwgUFdNX0NMS19FRl9DVFJMLCAyNCwgMCk7Cj4KPiAgc3Rh
dGljIFQ3X0NPTVBfU0VMKHB3bV9hb19hLCBQV01fQ0xLX0FPX0FCX0NUUkwsIDksIDB4MywgdDdf
cHdtX3BhcmVudHMpOwo+ICBzdGF0aWMgVDdfQ09NUF9ESVYocHdtX2FvX2EsIFBXTV9DTEtfQU9f
QUJfQ1RSTCwgMCwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2EsIFBXTV9DTEtf
QU9fQUJfQ1RSTCwgOCwgMCk7Cj4gK3N0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2EsIFBXTV9D
TEtfQU9fQUJfQ1RSTCwgOCwgQ0xLX0lHTk9SRV9VTlVTRUQpOwo+Cj4gIHN0YXRpYyBUN19DT01Q
X1NFTChwd21fYW9fYiwgUFdNX0NMS19BT19BQl9DVFJMLCAyNSwgMHgzLCB0N19wd21fcGFyZW50
cyk7Cj4gIHN0YXRpYyBUN19DT01QX0RJVihwd21fYW9fYiwgUFdNX0NMS19BT19BQl9DVFJMLCAx
NiwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2IsIFBXTV9DTEtfQU9fQUJfQ1RS
TCwgMjQsIDApOwo+ICtzdGF0aWMgVDdfQ09NUF9HQVRFKHB3bV9hb19iLCBQV01fQ0xLX0FPX0FC
X0NUUkwsIDI0LCBDTEtfSUdOT1JFX1VOVVNFRCk7Cj4KPiAgc3RhdGljIFQ3X0NPTVBfU0VMKHB3
bV9hb19jLCBQV01fQ0xLX0FPX0NEX0NUUkwsIDksIDB4MywgdDdfcHdtX3BhcmVudHMpOwo+ICBz
dGF0aWMgVDdfQ09NUF9ESVYocHdtX2FvX2MsIFBXTV9DTEtfQU9fQ0RfQ1RSTCwgMCwgOCk7Cj4g
LXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2MsIFBXTV9DTEtfQU9fQ0RfQ1RSTCwgOCwgMCk7
Cj4gK3N0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2MsIFBXTV9DTEtfQU9fQ0RfQ1RSTCwgOCwg
Q0xLX0lHTk9SRV9VTlVTRUQpOwo+Cj4gIHN0YXRpYyBUN19DT01QX1NFTChwd21fYW9fZCwgUFdN
X0NMS19BT19DRF9DVFJMLCAyNSwgMHgzLCB0N19wd21fcGFyZW50cyk7Cj4gIHN0YXRpYyBUN19D
T01QX0RJVihwd21fYW9fZCwgUFdNX0NMS19BT19DRF9DVFJMLCAxNiwgOCk7Cj4gLXN0YXRpYyBU
N19DT01QX0dBVEUocHdtX2FvX2QsIFBXTV9DTEtfQU9fQ0RfQ1RSTCwgMjQsIDApOwo+ICtzdGF0
aWMgVDdfQ09NUF9HQVRFKHB3bV9hb19kLCBQV01fQ0xLX0FPX0NEX0NUUkwsIDI0LCBDTEtfSUdO
T1JFX1VOVVNFRCk7Cj4KPiAgc3RhdGljIFQ3X0NPTVBfU0VMKHB3bV9hb19lLCBQV01fQ0xLX0FP
X0VGX0NUUkwsIDksIDB4MywgdDdfcHdtX3BhcmVudHMpOwo+ICBzdGF0aWMgVDdfQ09NUF9ESVYo
cHdtX2FvX2UsIFBXTV9DTEtfQU9fRUZfQ1RSTCwgMCwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dB
VEUocHdtX2FvX2UsIFBXTV9DTEtfQU9fRUZfQ1RSTCwgOCwgMCk7Cj4gK3N0YXRpYyBUN19DT01Q
X0dBVEUocHdtX2FvX2UsIFBXTV9DTEtfQU9fRUZfQ1RSTCwgOCwgQ0xLX0lHTk9SRV9VTlVTRUQp
Owo+Cj4gIHN0YXRpYyBUN19DT01QX1NFTChwd21fYW9fZiwgUFdNX0NMS19BT19FRl9DVFJMLCAy
NSwgMHgzLCB0N19wd21fcGFyZW50cyk7Cj4gIHN0YXRpYyBUN19DT01QX0RJVihwd21fYW9fZiwg
UFdNX0NMS19BT19FRl9DVFJMLCAxNiwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2Fv
X2YsIFBXTV9DTEtfQU9fRUZfQ1RSTCwgMjQsIDApOwo+ICtzdGF0aWMgVDdfQ09NUF9HQVRFKHB3
bV9hb19mLCBQV01fQ0xLX0FPX0VGX0NUUkwsIDI0LCBDTEtfSUdOT1JFX1VOVVNFRCk7Cj4KPiAg
c3RhdGljIFQ3X0NPTVBfU0VMKHB3bV9hb19nLCBQV01fQ0xLX0FPX0dIX0NUUkwsIDksIDB4Mywg
dDdfcHdtX3BhcmVudHMpOwo+ICBzdGF0aWMgVDdfQ09NUF9ESVYocHdtX2FvX2csIFBXTV9DTEtf
QU9fR0hfQ1RSTCwgMCwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2csIFBXTV9D
TEtfQU9fR0hfQ1RSTCwgOCwgMCk7Cj4gK3N0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2csIFBX
TV9DTEtfQU9fR0hfQ1RSTCwgOCwgQ0xLX0lHTk9SRV9VTlVTRUQpOwo+Cj4gIHN0YXRpYyBUN19D
T01QX1NFTChwd21fYW9faCwgUFdNX0NMS19BT19HSF9DVFJMLCAyNSwgMHgzLCB0N19wd21fcGFy
ZW50cyk7Cj4gIHN0YXRpYyBUN19DT01QX0RJVihwd21fYW9faCwgUFdNX0NMS19BT19HSF9DVFJM
LCAxNiwgOCk7Cj4gLXN0YXRpYyBUN19DT01QX0dBVEUocHdtX2FvX2gsIFBXTV9DTEtfQU9fR0hf
Q1RSTCwgMjQsIDApOwo+ICtzdGF0aWMgVDdfQ09NUF9HQVRFKHB3bV9hb19oLCBQV01fQ0xLX0FP
X0dIX0NUUkwsIDI0LCBDTEtfSUdOT1JFX1VOVVNFRCk7Cj4KPiAgc3RhdGljIGNvbnN0IHN0cnVj
dCBjbGtfcGFyZW50X2RhdGEgdDdfc3lzX3BjbGtfcGFyZW50cyA9IHsgLmZ3X25hbWUgPSAic3lz
IiB9Owo+Cj4gQEAgLTEwMTUsMTAgKzEwMTUsMTAgQEAgc3RhdGljIFQ3X1NZU19QQ0xLKHN5c190
c19ncHUsICAgICAgICAgIFNZU19DTEtfRU4wX1JFRzIsIDMxLCAgIDApOwo+ICBzdGF0aWMgVDdf
U1lTX1BDTEsoc3lzX3RzX25uYSwgICAgICAgICBTWVNfQ0xLX0VOMF9SRUczLCAwLCAgICAwKTsK
PiAgc3RhdGljIFQ3X1NZU19QQ0xLKHN5c190c192cHUsICAgICAgICAgU1lTX0NMS19FTjBfUkVH
MywgMSwgICAgMCk7Cj4gIHN0YXRpYyBUN19TWVNfUENMSyhzeXNfdHNfaGV2YywgICAgICAgICAg
ICAgICAgU1lTX0NMS19FTjBfUkVHMywgMiwgICAgMCk7Cj4gLXN0YXRpYyBUN19TWVNfUENMSyhz
eXNfcHdtX2FvX2FiLCAgICAgIFNZU19DTEtfRU4wX1JFRzMsIDMsICAgIDApOwo+IC1zdGF0aWMg
VDdfU1lTX1BDTEsoc3lzX3B3bV9hb19jZCwgICAgICBTWVNfQ0xLX0VOMF9SRUczLCA0LCAgICAw
KTsKPiAtc3RhdGljIFQ3X1NZU19QQ0xLKHN5c19wd21fYW9fZWYsICAgICAgU1lTX0NMS19FTjBf
UkVHMywgNSwgICAgMCk7Cj4gLXN0YXRpYyBUN19TWVNfUENMSyhzeXNfcHdtX2FvX2doLCAgICAg
IFNZU19DTEtfRU4wX1JFRzMsIDYsICAgIDApOwo+ICtzdGF0aWMgVDdfU1lTX1BDTEsoc3lzX3B3
bV9hb19hYiwgICAgICBTWVNfQ0xLX0VOMF9SRUczLCAzLCAgICBDTEtfSUdOT1JFX1VOVVNFRCk7
Cj4gK3N0YXRpYyBUN19TWVNfUENMSyhzeXNfcHdtX2FvX2NkLCAgICAgIFNZU19DTEtfRU4wX1JF
RzMsIDQsICAgIENMS19JR05PUkVfVU5VU0VEKTsKPiArc3RhdGljIFQ3X1NZU19QQ0xLKHN5c19w
d21fYW9fZWYsICAgICAgU1lTX0NMS19FTjBfUkVHMywgNSwgICAgQ0xLX0lHTk9SRV9VTlVTRUQp
Owo+ICtzdGF0aWMgVDdfU1lTX1BDTEsoc3lzX3B3bV9hb19naCwgICAgICBTWVNfQ0xLX0VOMF9S
RUczLCA2LCAgICBDTEtfSUdOT1JFX1VOVVNFRCk7Cj4gIHN0YXRpYyBUN19TWVNfUENMSyhzeXNf
cHdtX2FiLCAgICAgICAgIFNZU19DTEtfRU4wX1JFRzMsIDcsICAgIDApOwo+ICBzdGF0aWMgVDdf
U1lTX1BDTEsoc3lzX3B3bV9jZCwgICAgICAgICBTWVNfQ0xLX0VOMF9SRUczLCA4LCAgICAwKTsK
PiAgc3RhdGljIFQ3X1NZU19QQ0xLKHN5c19wd21fZWYsICAgICAgICAgU1lTX0NMS19FTjBfUkVH
MywgOSwgICAgMCk7Cj4KPiBiYXNlLWNvbW1pdDogMjUzZjg2NjYwYzFmODgyZmJmNTU0ZGI1ZWFh
MzRiYzVkNjZkYzdlOAo+IC0tCj4gMi41Ni4xCj4KcGluZwoKX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGlu
dXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3Jn
L21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
