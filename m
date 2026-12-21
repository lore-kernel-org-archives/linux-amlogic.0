Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EFCE606A31A
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 03:47:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JYq4A+p4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C11+I7Qt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ELMgCEcV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MS5TIW0U7ijieVWfcgDqUC65q/HgQJxXsW2ZsXfUXiI=; b=JYq4A+p4G+zjJtCrvUXaHJpw+7
	74IehAVT29c3MZ4hE0trkIiUZtKG0kFrmwiY9s3sIiD7o1ke6bTzyjHi3GTnHhHTNAKP/U4nDhSp7
	JkTIpomwXchlDUNilETZwJk+yUKn8bHxlLKV1lwIUmi/1YEQU7y0y79ypfDNexi1pUUrXqzMKP7Ws
	iGmrE8OoxXqgS6gkv7XZPqeeh2lRXprLXMZ9c2K1BuvORFojigic7BnvXWZr1dvi0ZQXB9evnUy5C
	he7px+qod4QnYQfN7stZoTFrpIjO9N2qdN0nOv6AHAULP6n2ROQm3GJKh6u3YQX92QBOUBFP2V+KT
	zpmt0L5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUMF-000000078Ta-0EGW;
	Mon, 21 Dec 2026 03:46:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUL1-000000078Qv-1HgN
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 03:45:43 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0vCXL2655447
	for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 03:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=; b=C11+I7Qt8lrrHpQl
	0E8YC27fGOVfUWS8dK1cXcFdVRJzgETcuX//xvyduAAIUaygwP8nfadml84ERafY
	f0JKy6lrg3tTeHf3EUp1AV4lV8UrjN3ORg2zkJVT/LrBbzUxkFNRl+c4glQI4BNP
	WtN/EIh3Hwkp7TGYIyHechlvYOMg0uouzqLDaH0r/2w4AXmKUKA8/qJtq1SYokNd
	JK95d9f3vNrEnn0SxbhW9ryDYjkLwPGqj9cLaJyoZFqGOYqSs3/6GnPOdoZyjx2Q
	1WdmghplFUtkLrYXN4RucsX07yyVo3TSI/PqS5+JN8Wh4cXNcLY+hKCvIYKLHkUl
	6e3WTg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnhgymjy9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 03:45:23 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f229e13935so2549306b3a.0
        for <linux-amlogic@lists.infradead.org>; Sun, 20 Dec 2026 19:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797824722; x=1798429522; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=ELMgCEcVZ2yLlFQ3rTglKLdtAQzGmIEkDXqiprF6dK51bu01ssjYsJQ+ODS+PX0MbJ
         Tm0DHzetHjGBMJPbr20auVPiI2koOfPcGtxLAphUhDpWagj86Q3VKLf5nRNQEBgfZRlE
         r2h8o9TdOGE8ptiWVqwdPSbaSzxhco0Me5cfgufji1JTgWWC+4ysEDs5bxp4MRY8qDeh
         TuSJjqshHjrdMj5ymTzIy2ZjZhSHNKVvSjH200NpT1m8e710jACx4z5SkinIjxNAT1zw
         IMnKASI1m3gM4dvdu+LQ973i0ceMip693DVlZ2p1eDCTAkU8DjcaGYVzc1/Y2NEenMfK
         mQMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797824722; x=1798429522;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J8vZ9CMLaKi7FNvw+uyntuVCfT9KdrSnj08HBuCZWqE=;
        b=Jc6FQA5lC1VzPKGG1uIMo7IfYqrmLBHymQWTzN+UkOJ037ko5W/UHA9WfUYDCeDTGd
         x4gjOJ10BLm4Q3+K4kWCrc5eKO8/5n8I63xoghjUMlz28EtVaMtVeDbtgVZCu4nW3JqH
         WF9YLYZRJ4eFvktwOCEH7XYtqzUVNiR1pZBKTtYy38110fkq/3ItK88yEKM2uD0nOSGT
         Wrb2WspTfjRp2/7Iw6/6QM439w/AwxCuI8ajCDQdnwcicTjnyW6t+8dKAeX10XIhCtJd
         Pg7HZf3NR/QF+OQPI88ZVFs4vZiQiL3dlRxFFgKnekRP/LS0kKImZ0ikZQsN6ECOFpi9
         mA8w==
X-Forwarded-Encrypted: i=1; AL+hErHrDo0EEWyfHSh4symVWD8ephVs+GLZvSAkR+DFDp1qPQX0+oaUTLxBLtbpMDfdYo7A4MZDe11atvC/THZD@lists.infradead.org
X-Gm-Message-State: AB4q+uESAFamOZkSnYklQiHa98CEfTMZbLjKDnLP9qN8QMTnqtrmLR2J
	xIKj9qMmkegJcTacCbs+CH0wkHTgcflUYAqYwe79EiBjLzFjzOLLxvnOfVF8zoFEUEAn1eE5hrV
	SdQdx/70k2awoumroTpKMw1QiGfZdIsz/CaZMCl8vwy0lkjfS8avsxLVL7bM2RS6QBdFRZUjyfg
	==
X-Gm-Gg: AZFdTZfe6TjNo7GfzpWHOv7rrzHjw7n1Z1Dv6VYNOePoYNKYoePttjEBN8f8wBMabEJ
	GAKDf8O4b5K4tp42IRAQeDY1CuieqDAlXaSh4BzeE6v7SlEDAY6ZHTsjxFnSehL4T27o8xczq4L
	PZoTKOqxU2vSkQYR2Si3pV+n5/8OJzlVNKWoSOJUz3payqVGoUoZr6RMADnsv6FaguwCv3zSgqv
	5ton3ELAXKYgnfe6B7NmbahqZwJh0l4lJQcIAKGYVs0/LgIz1rsuXNbL3TcRIz18imDu/ZhZzP5
	Jdfa5IaTVFGucTnRN3NZL80v4Hn2n+iiBTG8hPrIzs694DTG11Rayini2hfLYVVeQMpUJfLVnMG
	jnBAqxjd3x7o/Fly4K2HtJwUA5ccJiVlSpTHtVTOrablhuHtMD+dZvepDEC+16NdKJVOP+DsAgV
	QRXQVf44vZuulI5Rw23w==
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802192a91.20.1797824722491;
        Sun, 20 Dec 2026 19:45:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a0f:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3b9b41e8a0amr3802177a91.20.1797824721987;
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm8924183a91.7.2026.12.20.19.45.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:45:21 -0800 (PST)
Message-ID: <c040920d-d656-419e-a137-0eea306057bd@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:15:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] PCI: meson: Raise N_FTS and advertise the matching L0s
 exit latency
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        Lucas Tanure <tanure@linux.com>, stable@vger.kernel.org
References: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261219-b4-pci-meson-n-fts-v1-1-65985ef811c3@iav.lv>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX8M156jHXt1hL
 F/iiVYC/nGy9oHo75acJlRkh8V5saTERUoW3FjN3vuXTXgrccs9hcU4XoHwBUwiJIBtiDNp4Hos
 fN1lUR17NfiBbO9+QDfSw9VFTvP9IUI=
X-Proofpoint-GUID: ppIsciPLh4lDCnQzJNTxhbrS7I-u48Z7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMCBTYWx0ZWRfX1CV47Ks7JjKs
 jjogt3efoQ5hFsFKfQMjfmAWtLgno7fFWzrVg9cg4+bVGzj0LqfAgJuzLAPWtwM8tw1NZxplprR
 7Ps4SenigHsNRJzEi1UuoVVidZohoPit49/Lph7ZgBWKrL41bEOQzFeTIPnKZk7xuMKrXxpHszf
 3GBlr7x6FZALI/xA1aGqIUlZeKMmNFEOWYbu79I5zfheOPPto6/WqEbHSo3DpCURE13gYobftwf
 bBZYqdxrpJbb8OTHosaRReeVzPZ7WS+v+AUKLlKYGMy3A6Apjk+69o2WWrm7ANZWZgyzBbp95MU
 RLzC8x365YZl0pMjPoeTRGN900NKOzetm1t77bceFoiEvN2FNCFhG7vLxk0XM7fvKy1l31Z6rLV
 Rt+xBDcluaSHTFqUdAAphgQW+UL50sdmUu6i16pxWEJBHz8QofKqoaIZaNbKObkRnnlGVRYaG1H
 oPJu2UhIEk6+VZ5UykQ==
X-Authority-Analysis: v=2.4 cv=RYAFmFtv c=1 sm=1 tr=0 ts=6b28a0d3 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=YG64nluAAAAA:20 a=VwQbUJbxAAAA:8 a=_5xAYZxb5ROwfIj3SJkA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-ORIG-GUID: ppIsciPLh4lDCnQzJNTxhbrS7I-u48Z7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 suspectscore=0 malwarescore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210010
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_194541_161850_1BEC0EC4 
X-CRM114-Status: GOOD (  34.96  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8xOS8yMDI2IDExOjU5IEFNLCBJZ29yIFZlbGtvdiB2aWEgQjQgUmVsYXkgd3JvdGU6
Cj4gRnJvbTogSWdvciBWZWxrb3YgPGlhdkBpYXYubHY+Cj4KPiBUaGUgZHJpdmVyIGxlYXZlcyBO
X0ZUUywgdGhlIG51bWJlciBvZiBGYXN0IFRyYWluaW5nIFNlcXVlbmNlcyB0aGUgUm9vdAo+IFBv
cnQgbmVlZHMgdG8gZ2V0IG91dCBvZiBMMHMsIGF0IHRoZSBoYXJkd2FyZSBkZWZhdWx0IG9mIDQ0
LiAgT24KPiBPRFJPSUQtSEM0IChTTTEsIEFTTTEwNjEgU0FUQSBiZWhpbmQgdGhlIHBvcnQsIDUg
R1QvcyB4MSkgdGhlIGxpbmsgdGhlbgo+IGRyb3BzIHdoZW4gQVNQTSBMMHMgYW5kIEwxIGFyZSBi
b3RoIG9uOiByZWJpbmRpbmcgYWhjaSwgd2hpY2ggcmVzZXRzIHRoZQo+IFNBVEEgcG9ydHMsIGxv
c2VzIHRoZSBBU00xMDYxIGFmdGVyIDIgdG8gMTcgcm91bmRzLCB1bnRpbCBpdCBnZXRzIFBFUlNU
Iy4KPiBTaW5jZSB2Ni4xOCB0aGUgQVNQTSBjb3JlIHR1cm5zIGJvdGggc3RhdGVzIG9uIGJ5IGRl
ZmF1bHQgb24gZGV2aWNldHJlZQo+IHBsYXRmb3JtcyBpZiBib3RoIGVuZHMgb2YgdGhlIGxpbmsg
c3VwcG9ydCB0aGVtLgo+Cj4gTW9yZSBGVFMgbWFrZSB0aGUgbG9zcyByYXJlcjogaXQgY2FtZSBp
biByb3VuZHMgNiBhbmQgMTEgd2l0aCAxMjgsIGluCj4gcm91bmQgMTAxIHdpdGggMTkyLCBhbmQg
bm90IGF0IGFsbCBpbiAxNzAwIHJvdW5kcyB3aXRoIDI1NS4gIFNldCAyNTUsIHRoZQo+IG1heGlt
dW0sIGFzIHBjaWUtZHctcm9ja2NoaXAgZG9lcy4KPgo+IDI1NSBGVFMgdGFrZSBhYm91dCAyIHVz
IGF0IDUgR1QvcywgYnV0IHRoZSBSb290IFBvcnQgYWR2ZXJ0aXNlcyBhbiBMMHMKPiBleGl0IGxh
dGVuY3kgb2YgNTEyIG5zIHRvIDEgdXMuICBBZHZlcnRpc2UgMiB1cyB0byA0IHVzLCB3aGljaCBp
cyB3aGF0Cj4gdGhlIFJLMzU2OCBSb290IFBvcnQgcmVwb3J0cywgc28gdGhhdCB0aGUgQVNQTSBj
b3JlIGxlYXZlcyBMMHMgb2ZmIGZvciBhbgo+IGVuZHBvaW50IHRoYXQgYWNjZXB0cyBsZXNzLiAg
VGhlIEFTTTEwNjEgYWNjZXB0cyBhdCBtb3N0IDEgdXMsIHNvCj4gT0RST0lELUhDNCBub3cgcnVu
cyB3aXRoIEwxIG9ubHkuCj4KPiBGaXhlczogOWMwZWY2ZDM0ZmRiICgiUENJOiBhbWxvZ2ljOiBB
ZGQgdGhlIEFtbG9naWMgTWVzb24gUENJZSBjb250cm9sbGVyIGRyaXZlciIpCj4gQ2M6IHN0YWJs
ZUB2Z2VyLmtlcm5lbC5vcmcgIyA2LjE4LngKPiBTaWduZWQtb2ZmLWJ5OiBJZ29yIFZlbGtvdiA8
aWF2QGlhdi5sdj4KPiAtLS0KPiBUaGlzIGlzIHRoZSBOX0ZUUyBjaGFuZ2UgdGhhdCB0aGUgY292
ZXIgbGV0dGVyIG9mIHRoZSBtZXNvbiBQQ0llIHN1c3BlbmQKPiBzZXJpZXMgdjMgbWVudGlvbnM7
IGl0IGRvZXMgbm90IGRlcGVuZCBvbiB0aGF0IHNlcmllcy4KPgo+IFRoZSAxNzAwIHJvdW5kcyB3
aXRoIDI1NSB3ZXJlIHJ1biB3aXRoIEwwcyBvbiBhbmQgdGhlIG9sZCBsYXRlbmN5LiAgV2l0aAo+
IHRoaXMgcGF0Y2ggTDBzIHN0YXlzIG9mZiBvbiBPRFJPSUQtSEM0OiAyMDAgcmViaW5kcywgdGhl
biAzIHMyaWRsZSwgNQo+IHN1c3BlbmQtdG8tUkFNIGFuZCAzIGhpYmVybmF0aW9uIGN5Y2xlcyAo
b24gdG9wIG9mIHRoZSBzdXNwZW5kIHNlcmllcyksCj4gbm8gbG9zcyBhbmQgbm8gZXJyb3IgaW4g
QUVSLgo+Cj4gV2l0aCBMMHMgb24sIHRoZSBSb290IFBvcnQgbG9nZ2VkIGEgUmVwbGF5IFRpbWVy
IFRpbWVvdXQgaW4gZXZlcnkgcm91bmQgSQo+IGNoZWNrZWQsIHdpdGggTl9GVFMgNDQsIDEyOCwg
MTkyIGFuZCAyNTUsIGFuZCB3aXRoIDI1NSBtb3N0bHkgYSByZXBsYXkKPiBudW1iZXIgcm9sbG92
ZXIgdG9vOyB3aXRoIEwxIGFsb25lIHRoZXJlIHdhcyBub25lLiAgSSBkbyBub3Qga25vdyB3aGlj
aAo+IGVuZCBvZiB0aGUgbGluayBpcyBhdCBmYXVsdC4KPgo+IFRlc3RlZCBvbiBvbmUgYm9hcmQg
d2l0aCBvbmUgZW5kcG9pbnQsIGF0IDUgR1QvcyBvbmx5LiAgSSBoYXZlIG5vIEcxMkEsCj4gRzEy
QiBvciBBWEcgYm9hcmQgdG8gdHJ5IGl0IG9uLiAgSWYgeW91IGhhdmUgb25lIGFuZCBzZWUgYSBk
ZXZpY2UgZHJvcAo+IG9mZiB0aGUgbGluayB3aXRoIEFTUE0gb24sIHBsZWFzZSB0cnkgdGhpcyBw
YXRjaC4KPgo+IFl1ZSwgd2hpY2ggTl9GVFMgZG9lcyBBbWxvZ2ljIHJlY29tbWVuZCBmb3IgdGhp
cyBjb250cm9sbGVyPwpJIHdvdWxkIHN1Z2dlc3QgdG8gdXNlIGRldmljZXRyZWVbMV0gdG8gcGFz
cyB0aGlzIGluZm9ybWF0aW9uIGZvciB0aGUgcGxhdGZvcm0KeW91IGFyZSB1c2luZyBzZWVpbmcg
dGhlIGlzc3VlIGluc3RlYWQgb2YgaGFyZCBjb3JkaW5nIGluIHRoZSBkcml2ZXIuCgpbMV3CoGR0
LXNjaGVtYS9kdHNjaGVtYS9zY2hlbWFzL3BjaS9wY2ktYnVzLWNvbW1vbi55YW1sIGF0IG1haW4g
wrcKZGV2aWNldHJlZS1vcmcvZHQtc2NoZW1hCjxodHRwczovL2dpdGh1Yi5jb20vZGV2aWNldHJl
ZS1vcmcvZHQtc2NoZW1hL2Jsb2IvbWFpbi9kdHNjaGVtYS9zY2hlbWFzL3BjaS9wY2ktYnVzLWNv
bW1vbi55YW1sI0wxMzE+CgotIEtyaXNobmEgQ2hhaXRhbnlhLgo+IC0tLQo+ICBkcml2ZXJzL3Bj
aS9jb250cm9sbGVyL2R3Yy9wY2ktbWVzb24uYyB8IDIwICsrKysrKysrKysrKysrKysrKysrCj4g
IDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9wY2kvY29udHJvbGxlci9kd2MvcGNpLW1lc29uLmMgYi9kcml2ZXJzL3BjaS9jb250cm9sbGVy
L2R3Yy9wY2ktbWVzb24uYwo+IGluZGV4IGZjZmRkMDMyZDkyNS4uMzdkM2E2NzgwYjkzIDEwMDY0
NAo+IC0tLSBhL2RyaXZlcnMvcGNpL2NvbnRyb2xsZXIvZHdjL3BjaS1tZXNvbi5jCj4gKysrIGIv
ZHJpdmVycy9wY2kvY29udHJvbGxlci9kd2MvcGNpLW1lc29uLmMKPiBAQCAtMjg3LDYgKzI4Nywy
MiBAQCBzdGF0aWMgdm9pZCBtZXNvbl9zZXRfbWF4X3JkX3JlcV9zaXplKHN0cnVjdCBtZXNvbl9w
Y2llICptcCwgaW50IHNpemUpCj4gIAlkd19wY2llX3dyaXRlbF9kYmkocGNpLCBvZmZzZXQgKyBQ
Q0lfRVhQX0RFVkNUTCwgdmFsKTsKPiAgfQo+ICAKPiArc3RhdGljIHZvaWQgbWVzb25fc2V0X2ww
c19leGl0X2xhdGVuY3koc3RydWN0IG1lc29uX3BjaWUgKm1wKQo+ICt7Cj4gKwlzdHJ1Y3QgZHdf
cGNpZSAqcGNpID0gJm1wLT5wY2k7Cj4gKwl1OCBvZmZzZXQgPSBkd19wY2llX2dldF9wY2llX2Nh
cChwY2kpOwo+ICsJdTMyIHZhbDsKPiArCj4gKwlkd19wY2llX2RiaV9yb193cl9lbihwY2kpOwo+
ICsKPiArCS8qIDJ1cyB0byA0dXM6IDI1NSBGVFMgdGFrZSAydXMgYXQgNSBHVC9zICovCj4gKwl2
YWwgPSBkd19wY2llX3JlYWRsX2RiaShwY2ksIG9mZnNldCArIFBDSV9FWFBfTE5LQ0FQKTsKPiAr
CUZJRUxEX01PRElGWShQQ0lfRVhQX0xOS0NBUF9MMFNFTCwgJnZhbCwgMHg2KTsKPiArCWR3X3Bj
aWVfd3JpdGVsX2RiaShwY2ksIG9mZnNldCArIFBDSV9FWFBfTE5LQ0FQLCB2YWwpOwo+ICsKPiAr
CWR3X3BjaWVfZGJpX3JvX3dyX2RpcyhwY2kpOwo+ICt9Cj4gKwo+ICBzdGF0aWMgaW50IG1lc29u
X3BjaWVfc3RhcnRfbGluayhzdHJ1Y3QgZHdfcGNpZSAqcGNpKQo+ICB7Cj4gIAlzdHJ1Y3QgbWVz
b25fcGNpZSAqbXAgPSB0b19tZXNvbl9wY2llKHBjaSk7Cj4gQEAgLTM0Niw2ICszNjIsNyBAQCBz
dGF0aWMgaW50IG1lc29uX3BjaWVfaG9zdF9pbml0KHN0cnVjdCBkd19wY2llX3JwICpwcCkKPiAg
CXBwLT5icmlkZ2UtPm9wcyA9ICZtZXNvbl9wY2lfb3BzOwo+ICAKPiAgCW1lc29uX3NldF9tYXhf
cmRfcmVxX3NpemUobXAsIE1BWF9SRUFEX1JFUV9TSVpFKTsKPiArCW1lc29uX3NldF9sMHNfZXhp
dF9sYXRlbmN5KG1wKTsKPiAgCj4gIAlyZXR1cm4gMDsKPiAgfQo+IEBAIC0zNzMsNiArMzkwLDkg
QEAgc3RhdGljIGludCBtZXNvbl9wY2llX3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBk
ZXYpCj4gIAlwY2kgPSAmbXAtPnBjaTsKPiAgCXBjaS0+ZGV2ID0gZGV2Owo+ICAJcGNpLT5vcHMg
PSAmZHdfcGNpZV9vcHM7Cj4gKwkvKiBXaXRoIHRoZSBkZWZhdWx0IE5fRlRTIG9mIDQ0IHRoZSBs
aW5rIGNhbiBkcm9wIHdpdGggTDBzIGFuZCBMMSBvbiAqLwo+ICsJcGNpLT5uX2Z0c1swXSA9IDI1
NTsgLyogR2VuMSAqLwo+ICsJcGNpLT5uX2Z0c1sxXSA9IDI1NTsgLyogR2VuMiAqLwo+ICAJcGNp
LT5wcC5vcHMgPSAmbWVzb25fcGNpZV9ob3N0X29wczsKPiAgCXBjaS0+bnVtX2xhbmVzID0gMTsK
PiAgCj4KPiAtLS0KPiBiYXNlLWNvbW1pdDogNDJhZmUxZjBlMzAyMGY5MjM1YmU3NGUzMDhjNjQ5
YTI1NDcwYWM1MQo+IGNoYW5nZS1pZDogMjAyNjEyMTktYjQtcGNpLW1lc29uLW4tZnRzLWI5ZWEz
NjdlODU2OQo+Cj4gQmVzdCByZWdhcmRzLAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFtbG9n
aWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFu
L2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
