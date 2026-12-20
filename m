Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755B0606A31A
	for <linux-amlogic@archiver.kernel.org>; Sun, 20 Dec 2026 18:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RtYcYe6j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IFD5emiN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:References
	:In-Reply-To:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8OuZZ6KPc8WO/uhiFxKgMFFxLXVRdb93s4tkbtCqGiI=; b=RtYcYe6jGF7HsoDySKFnBSbcQk
	4vNEqsMaCyHn/MNQXKmiQbuXTnb2sZrjRecWcqjHpGYWoQ6KOC1TExHxBjttneslIKLUL0M/vXh4C
	/HlMZ2M+TT44zUChzjzT8w6oA+leTIMatLk1IR/y6QTv/1+b+da5Dy6hOfYe4G3A6leSi14VUsHYE
	Sh9qA4r8J7cgu5hEzB4SHxknYQ5QiUZXgtDbdsXoNJ1EhdxLugRKur+2okNjZDjkiFPYKS8FBNyR1
	NoJgfs7sKr/klwL4op5NQBKEd9VzA/ZlQm/1yAL6Lc2S4Pr0qcUGKfWJOy71VRytx4VNcEK7qnT43
	LFX9hHIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLaQ-00000006eXK-1IwA;
	Sun, 20 Dec 2026 18:24:46 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfLaN-00000006eVy-0GbB
	for linux-amlogic@lists.infradead.org;
	Sun, 20 Dec 2026 18:24:45 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1565718f8f.1
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 10:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797791081; x=1798395881; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=IFD5emiN2smZkSJKMT0qccjUn7rs4w5SJ2wZP5k8uM4nEaLFg6skxKTp8x3E21xTXE
         9F2JwqMeX901VWlIyah1LFTrVvqY9LEM+tVCeDrCNmXIrdU8ilM/4h7eIPsscwKjYAZJ
         +synqMyvnKqa2A+gZpK90t4R8kj0K1Oaf/ahG8WKGD3rj7mC3/4zYqKvIlbtM8BnnlKn
         H/+cZrDbN/mHZy+g2HuAmjd0pvpCApJvU+6JFd1N09vnaOCAVE7OKu5n0TTXT1th9lzc
         ZOZX+3GQm3xUL4jlf6fSvX4q13qw3eSfQ5BLBqY4OUkJpY7mcx12pReIZah+2Ptuqy0A
         AmKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791081; x=1798395881;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVF4V6MzgnoOf1+NoLDz8SWdiby3ZwKmNymB2/lQwgc=;
        b=FDYFWELLpYajIkEVBBdyuo9E+W51dMZPJ/gjTanP+Jsarxt0fxUKVQLcE+bakI3F+o
         Qo6pCHsSuNyRLDbUbLyE+zzJWpXjDWVZQA8YmtTJP8ysmwvZueZPxyPAEIzpZD+FhzhL
         7mFb+hMG1QMy+jujrKxcoDWOytwE4VlTatjQfjzrU1XoU3ePGj2yl3YCYlwxyAetNoNF
         dnYddHMufzhgWz+k+rbRg9iDhRu1VzifL/8FWeoA+nw+rm0RtStkTix8JSihbtuqHC8k
         IR8gNMxij3TX/6/17EtC12XKAljfJB68v0jc3wWsb2f96vh49zF1BM2V2oJcJUumnMbc
         Nucw==
X-Forwarded-Encrypted: i=1; AL+hErHyjZYx0mwK/oxijnM3pIB/FOO6ia+kIbmX60q4DZhi1uHi4laLMFFrTCwugbfTgoPQlJmhAjDroD7tjglz@lists.infradead.org
X-Gm-Message-State: AB4q+uGG6aTbblctUUQI2/ihd/iENTVSF2UG7VlGQyYNd1zzRt1HYmAP
	1ZQMuU3fPf2D1vSVzx4Pn7rFNNhNk4jNsU8XxgDYzJJi6wNuFqJ6R17C1/V9jmawQvs=
X-Gm-Gg: AZFdTZfkjVBfSGb6RCIRnzUF8HE4bUyZKOanetI+NXsqjmnSPAyT7mm4MMOLhiQe82g
	bj4gPdLG2qJX/muih5IJO3jqiXksbZf4l6/XKEGc1/ILOobEEcW/DbRPHqVtzM2Nlj7CD+Ra9bZ
	oo//nVRhf0i4H0QfMSzCFAZyVaV4Kqq+K1xKTvDkR/Y5LNBk82nx7vrZi8zeMBsZYFIqkJVT6Yt
	y6jBpbGKCK6vjN+yBsPy+GheH8UdJRf/tRJzzTVYUW1VjM2+tRvdb/oWmiAdyeC7Z0dCYPeTUQY
	z/R+T+uDSIxPds1/e+41I0hpqim4Wq+6oHh7nh4WS4lq9HKWLZebQOuY6lAoJ4iwKeo7ovdAQi1
	INkpi9bswy+Uml0DCvh+SX2aB2Ec48YrYXSqclcqp0IOy74OTMI1iuoIqMkqEZtx92xx/DMbeGm
	wKd9Y0Ted1XV7sdYXZJLOg9XwOaqInZIz7MOSsWNF6w9APjXMXgIe2ItBcVLGuxektRaxgv1Kwc
	OC0wP0kWwdsHfG8luzqbQOYufg1nYGPrOcgHUrhqF1dRtGHmMtEFQahaCwL+7wu+ukkrGKwriQj
	QPK4zeSk6g7rudkggXY0SsSKIjcz8MNLKctPd4SjzaM8alJ7HgmMM66QJFYxS91Pyk9E/9Y=
X-Received: by 2002:a05:6000:144c:b0:4ef:29b6:4e3a with SMTP id ffacd0b85a97d-4ef29b64ee6mr7089992f8f.20.1797791081137;
        Sun, 20 Dec 2026 10:24:41 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f461f8sm13087778f8f.13.2026.12.20.10.24.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:24:40 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Lucas Tanure <tanure@linux.com>, Neil Armstrong
 <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor
 Dooley <conor+dt@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-mmc@vger.kernel.org
Subject: Re: [PATCH 0/5] mmc: meson-gx: HS400 on the T7
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
Date: Sun, 20 Dec 2026 19:24:39 +0100
Message-ID: <1jik0n3j4o.fsf@starbuckisacylon.baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_102443_131133_2C8F21F4 
X-CRM114-Status: GOOD (  31.80  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlIDE1IERlYyAyMDI2IGF0IDIyOjQwLCBMdWNhcyBUYW51cmUgPHRhbnVyZUBsaW51eC5j
b20+IHdyb3RlOgoKPiBUaGUgbWVzb24tZ3ggZHJpdmVyIHR1cm5zIEhTNDAwIG9mZiBvbiBldmVy
eSBBbWxvZ2ljIFNvQywgc28gZU1NQwo+IGNhcmRzIHN0YXkgYXQgSFMyMDAuIFRoaXMgc2VyaWVz
IGVuYWJsZXMgSFM0MDAgb24gdGhlIFQ3LCBmb2xsb3dpbmcKPiB0aGUgVDcgdmVuZG9yIGRyaXZl
ciwgYW5kIGVuYWJsZXMgaXQgb24gdGhlIEtoYWRhcyBWSU00LCB3aG9zZSBlTU1DCj4gKFNhbXN1
bmcsIGVNTUMgNS4xKSBoYXMgaXRzIGRhdGEgc3Ryb2JlIHdpcmVkIHRvIHRoZSBTb0MuCj4KPiAg
LSBQYXRjaCAxIGRlc2NyaWJlcyB0aGUgZU1NQyByZXNldCBsaW5lIG9mIHRoZSBWSU00LiBJdCBk
b2VzIG5vdAo+ICAgIGRlcGVuZCBvbiB0aGUgcmVzdC4KPiAgLSBQYXRjaCAyIHNldHMgdXAgdGhl
IGRhdGEgc3Ryb2JlIGFuZCB0dW5lcyB0aGUgc3Ryb2JlIHNoaWZ0IGFmdGVyCj4gICAgdGhlIHN3
aXRjaCB0byBIUzQwMDogaXQgcmVhZHMgRVhUX0NTRCBhdCBlYWNoIG9mIHRoZSA2NCBzaGlmdHMg
YW5kCj4gICAgdGFrZXMgdGhlIG1pZGRsZSBvZiB0aGUgbG9uZ2VzdCB3b3JraW5nIHJhbmdlLCBh
cyBtdGstc2QgZG9lcy4KPiAgICBUaGUgZ29vZCByYW5nZSBkZXBlbmRzIG9uIHRoZSBib2FyZC4K
PiAgLSBQYXRjaCAzIHR1bmVzIHRoZSBDTUQgaW5wdXQgZGVsYXksIHdoaWNoIGEgMjAwIE1IeiBi
dXMgbmVlZHMuCj4gIC0gUGF0Y2ggNCBydW5zIHRoZSBmaXJzdCBjbG9jayBpbnB1dCBhdCA4MDAg
TUh6IGluIEhTNDAwIG9ubHksIHNvCj4gICAgdGhlIGJ1cyByZWFjaGVzIDIwMCBNSHogaW5zdGVh
ZCBvZiAxNjYgTUh6LiBPdGhlciBtb2RlcyBrZWVwIHRoZQo+ICAgIGNyeXN0YWwsIGFzIHRoZWly
IHR1bmluZyBuZWVkcyBhIGRpdmlkZXIgYWJvdmUgb25lLgo+ICAtIFBhdGNoIDUgZW5hYmxlcyBI
UzQwMCBvbiB0aGUgVklNNC4gV2l0aG91dCBwYXRjaCAyIHRoZSBkcml2ZXIKPiAgICBzdGlsbCBj
bGVhcnMgdGhlIEhTNDAwIGNhcGFiaWxpdHksIHNvIHRoaXMgcGF0Y2ggaXMgc2FmZSB0byBhcHBs
eQo+ICAgIG9uIGl0cyBvd24uCj4KPiBFbmhhbmNlZCBzdHJvYmUgaXMgbm90IHVzZWQ7IHRoZSB2
ZW5kb3IgZHJpdmVyIGRvZXMgbm90IHVzZSBpdCBlaXRoZXIuCj4KPiBUZXN0ZWQgb24gdGhlIEto
YWRhcyBWSU00OiBzZXF1ZW50aWFsIHJlYWRzIGdvIGZyb20gMTQ2IE1CL3MgKEhTMjAwKQo+IHRv
IDE3MiBNQi9zIChIUzQwMCBhdCAxNjYgTUh6KSBhbmQgMTg0IE1CL3MgKEhTNDAwIGF0IDIwMCBN
SHopLCB3aXRoCj4gbm8gSS9PIGVycm9ycywgYWxzbyBhZnRlciB3YXJtIHJlYm9vdHMuIE9ubHkg
dGhpcyBib2FyZCB3YXMgdGVzdGVkOwo+IHRlc3RzIG9uIG90aGVyIFQ3IGJvYXJkcyBhcmUgd2Vs
Y29tZS4KPgo+IGxpbnV4LW5leHQgZG9lcyBub3QgYm9vdCBvbiB0aGUgVDcgYXMgaXM6IHNpbmNl
IDViMDdjMzYxMjllNwo+ICgiZmlybXdhcmU6IGFybTogc2NtaTogQWRkIGNlbnRyYWxpemVkIGRl
dGVjdGlvbiBvZiB0cnVuY2F0ZWQKPiByZXBsaWVzIikgZXZlcnkgU0NNSSBjbG9jayBmYWlscywg
YW5kIHRoZSBTRCBhbmQgZU1NQyBob3N0cyB0aGVuIGZhaWwKPiB0byBwcm9iZS4gVGhlIHRlc3Rz
IGFib3ZlIHJhbiB3aXRoIHRoYXQgY2hlY2sgcmVkdWNlZCB0byBhIHdhcm5pbmcuCj4gVGhpcyBp
cyB1bnJlbGF0ZWQgdG8gdGhlIHNlcmllczsgcmVwb3J0ZWQgaGVyZToKPiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9hcm0tc2NtaS9DQUpYX1ErMjFhMVVWRTFDQ1hFR1FjNC1wZGd1X2Z1MzJvaHhz
cGc1aD1Tdzd6UGRLZFFAbWFpbC5nbWFpbC5jb20vCj4KPiBQYXRjaGVzIDIsIDMgYW5kIDQgYXJl
IGZvciB0aGUgbW1jIHRyZWUsIDEgYW5kIDUgZm9yIHRoZSBBbWxvZ2ljIHRyZWUuCgpIaSBMdWNh
cywKCkkgaGF2ZSBtZWFzdXJlZCB0aGUgdGltaW5ncyBvZiB0aGlzIGNvbnRyb2xsZXIgb24gRzEy
QiBhbmQgR1hMIGZvciBhCndoaWxlLCBhbmQgSSBhbSB3b3JyaWVkIGFib3V0IHRoZSBjbG9jayB0
aW1pbmcgdGhhdCB0aGlzIHNlcmllcyB1c2VzIGluCkhTNDAwLgoKVGhlIHBoYXNlIGZpZWxkcyBk
byBub3QgYmVoYXZlIGFzIHRoZSBkb2N1bWVudGF0aW9uIHNheXMuIGNvcmVfcGhhc2UgYW5kCnR4
X3BoYXNlIGFyZSBkb2N1bWVudGVkIGFzIHF1YXJ0ZXJzIG9mIHRoZSBjb3JlIGNsb2NrIHBlcmlv
ZC4gSW4gbXkKbWVhc3VyZW1lbnRzLCB0aGV5IG9ubHkgYmVoYXZlIHRoYXQgd2F5IHdoZW4gdGhl
IGRpdmlkZXIgaXMgYSBtdWx0aXBsZQpvZiA0LiBBdCBvdGhlciBkaXZpZGVycyB0aGV5IGxhbmQg
c29tZXdoZXJlIGxlc3Mgb2J2aW91cywgYW5kIGF0IGRpdmlkZXIKMSB0aGV5IGhhdmUgbm8gZWZm
ZWN0IGF0IGFsbC4KCk15IGd1ZXNzIGlzIHRoZSBIVyBjb3VudHMgdGhlIGN5Y2xlcyBvZiB0aGUg
aW5wdXQgY2xvY2sgY29tcGFyZWQgdG8gdGhlCnBvc3QgZGl2aWRlciBjbG9jayBzb21laG93LgoK
SW4gSFM0MDAsIHRoaXMgc2VyaWVzIHNldHMgY29yZSBwaGFzZSAwIGFuZCB0eCBwaGFzZSAwLiBB
dCBkaXZpZGVyIDIKKHBhdGNoIDQsIDgwMCBNSHogLyAyKSBhbmQgYXQgZGl2aWRlciAzIChwYXRj
aCAyLCAxIEdIeiAvIDMpLCB0aGVzZSB0d28KcGhhc2VzIGxhbmQgb24gdGhlIHNhbWUgdGljaywg
c28gdGhlIGNvbnRyb2xsZXIgbGF1bmNoZXMgdGhlIGRhdGEgb24gdGhlCmNsb2NrIGVkZ2UuIE9u
bHkgdGhlIGZpeGVkIHR4X2RlbGF5IG9mIDE2IHN0ZXBzLCBhYm91dCAwLjggbnMsIG1vdmVzIHRo
ZQpjbG9jayBhd2F5IGZyb20gdGhlIGRhdGEuIE9uIEcxMkIgYXQgMjAwIE1IeiwgcmVhbCBkYXRh
IHdyaXRlcyBmYWlsIHdoZW4KdGhlIGNsb2NrIGlzIGRlbGF5ZWQgYnkgbGVzcyB0aGFuIGFib3V0
IDUwMCBwcywgd2hpY2ggcmVhZGJhY2sKY29uZmlybXMuIFNvIDAuOCBucyBsZWF2ZXMgYWJvdXQg
MC4zIG5zIG9mIG1hcmdpbi4gVGhlIHNpemUgb2YgYSBkZWxheQpzdGVwIGNoYW5nZXMgZnJvbSBi
b2FyZCB0byBib2FyZCwgZnJvbSA1MCB0byA2MiBwcyBvbiB0aGUgYm9hcmRzIEkgaGF2ZQp0cmll
ZCwgc28gdGhpcyBzZXR0aW5nIGlzIGxpa2VseSB0byBiZSB1bnN0YWJsZS4KClRoZSB1cHN0cmVh
bSBkZWZhdWx0LCBjb3JlIDE4MMKwIGFuZCB0eCAwwrAsIHdvcmtzIGJldHRlciBoZXJlLiBBdCBk
aXZpZGVyCjIgaXQgcHV0cyB0aGUgY2xvY2sgZWRnZSBleGFjdGx5IGhhbGYgYSBVSSBmcm9tIHRo
ZSBkYXRhIGxhdW5jaC4gT24gRzEyQgpJIHNhdyBubyBkYXRhLXdyaXRlIGZhaWx1cmUgd2l0aCBp
dCBvdmVyIHRoZSBmdWxsIHJhbmdlIG9mIHRoZSBkZWxheQpsaW5lLCAwIHRvIGFib3V0IDMgbnMu
IEF0IGRpdmlkZXIgMywgd2hpY2ggcGF0Y2ggMiB1c2VzIG9uIGl0cyBvd24sIG5vCnBhaXIgb2Yg
cGhhc2UgdmFsdWVzIHB1dHMgdGhlIGNsb2NrIGluIHRoZSBtaWRkbGUgb2YgdGhlIFVJLgoKdHhf
ZGVsYXkgYWxzbyBkZWxheXMgd2hhdCB0aGUgY2FyZCBzZW5kcyBiYWNrLiBPbiBHMTJCIGF0IDEg
R0h6IC8gMywKY29yZSBwaGFzZSAwIHdpdGggdGhlIGNsb2NrIGRlbGF5ZWQgYnkgODAwIHBzIG1h
a2VzIENNRDEzIGZhaWwsIHVubGVzcwp0aGUgQ01EIGlucHV0IGRlbGF5IGlzIHR1bmVkIHRvIGNv
bXBlbnNhdGUuCgpBIHdyaXRlIHRlc3QgaXMgZGVzdHJ1Y3RpdmUsIHNvIHRoZSBkcml2ZXIgY2Fu
bm90IHJlYWxseSB0dW5lIHRoZSB3cml0ZQp0aW1pbmcgYXQgcnVudGltZS4KCldlIGNhbid0IGRv
IHdyaXRlIHR1bmluZ3Mgc28gdGhlIHNldHRpbmcgbXVzdCBiZSBjb3JyZWN0IGJ5IGRlc2lnbi4K
QSBzZXR0aW5nIGFzIGNsb3NlIHRvIHRoZSBlZGdlIGFzIHdoYXQgeW91IHByb3Bvc2UgaGVyZSBj
YW4gY2F1c2UKb2NjYXNpb25hbCB3cml0ZSBvciBjb21tYW5kIGVycm9ycyBpbiB0aGUgZmllbGQu
CgpJbiB0aGVvcnkgdGhlIFQ3IHN0aWxsIHNoYXJlIHRoZSBzYW1lIHYzIElQIGFzIHRoZSBHMTIg
YnV0IGl0IGNhbgpiZWhhdmUgZGlmZmVyZW50bHkgZnJvbSB3aGF0IEkgbWVhc3VyZWQsIHNvIEkg
bWF5IGJlIG1pc3NpbmcKc29tZXRoaW5nLiBDYW4geW91IHRyeSB0aGUgZGVmYXVsdCBwaGFzZXMg
YXQgZGl2aWRlciAyLCB3aXRob3V0IHRoZQp0eF9kZWxheSBvdmVycmlkZSwgb24gdGhlIFZJTTQ/
IEEgc3dlZXAgb2YgdHhfZGVsYXkgYWdhaW5zdCBjb3JlIHBoYXNlCndvdWxkIGFsc28gdGVsbCB1
cyBhIGxvdC4gVGhlIHN3ZWVwIG11c3Qgc2VwYXJhdGUgZGF0YS13cml0ZSBmYWlsdXJlcwpmcm9t
IENNRC1yZXNwb25zZSBmYWlsdXJlcywgYmVjYXVzZSB0eF9kZWxheSBtb3ZlcyBib3RoLgoKSSBo
YXZlIGEgc2VyaWVzIHRoYXQgc2V0cyB0aGUgY2xvY2sgdGltaW5ncyBmcm9tIHRoZSBkaXZpZGVy
IGFuZCBhZGRzCkhTNDAwIG9uIHRvcC4KCmh0dHBzOi8vZ2l0aHViLmNvbS9qYnJ1bjN0L2xpbnV4
L2NvbW1pdHMvYW1sb2dpYy9oczQwMC8KCkl0IHN0aWxsIG5lZWRzIHNvbWUgd29yay4gSSdtIGhv
cGluZyB0byBwb3N0IGl0IGFmdGVyIHRoZSBicmVhay4KSXQgd291bGQgYmUgZ3JlYXQgaWYgeW91
IGNvdWxkIHRlc3QgaXQgb24gdGhlIFZJTTQuCgo+Cj4gTHVjYXMgVGFudXJlICg1KToKPiAgIGFy
bTY0OiBkdHM6IGFtbG9naWM6IHQ3OiBraGFkYXMtdmltNDogZGVzY3JpYmUgdGhlIGVNTUMgcmVz
ZXQgbGluZQo+ICAgbW1jOiBtZXNvbi1neDogc3VwcG9ydCBIUzQwMCBvbiB0aGUgVDcKPiAgIG1t
YzogbWVzb24tZ3g6IHR1bmUgdGhlIENNRCBkZWxheSBmb3IgSFM0MDAgb24gdGhlIFQ3Cj4gICBt
bWM6IG1lc29uLWd4OiBydW4gSFM0MDAgYXQgMjAwIE1IeiBvbiB0aGUgVDcKPiAgIGFybTY0OiBk
dHM6IGFtbG9naWM6IHQ3OiBraGFkYXMtdmltNDogZW5hYmxlIEhTNDAwIG9uIHRoZSBlTU1DCj4K
PiAgLi4uL2FtbG9naWMvYW1sb2dpYy10Ny1hMzExZDIta2hhZGFzLXZpbTQuZHRzIHwgICA3ICsK
PiAgZHJpdmVycy9tbWMvaG9zdC9tZXNvbi1neC1tbWMuYyAgICAgICAgICAgICAgIHwgMTczICsr
KysrKysrKysrKysrKysrLQo+ICAyIGZpbGVzIGNoYW5nZWQsIDE3NCBpbnNlcnRpb25zKCspLCA2
IGRlbGV0aW9ucygtKQo+Cj4KPiBiYXNlLWNvbW1pdDogYjllNmU1MjQ2NWM5NjcxYmYwMDYzMTQw
NDFhOWY4ZmQ1Mjc3ZjliMQo+IC0tIAo+IDIuNTYuMQo+CgotLSAKSmVyb21lCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxp
bmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmlu
ZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
