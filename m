Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5958606A329
	for <linux-amlogic@archiver.kernel.org>; Mon, 14 Dec 2026 16:18:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p37UlJ+D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RU4ZAzJK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xM4VR0ooRZq0ipPh3wfpIwWOGqmkvx/9h/F8TmXPwbw=; b=p37UlJ+Dc3nkLEEiioYlTVgEl7
	7PDjmmQ3n36raSuWPQxBiaW2mwTOPVbCrirw3f6DORgQ1/pUOHBzdofw6VUtOXMPKEEW8V7zDumBr
	twzKibJd6WAr2R+z4gf5wvdxJobCrV9OtHtKY65qfZKACkR0IzyVxhzx0GoH7Yd52C+TXXiHKQsbm
	BiRjUvttLcjnj+MTLec+Ou//9SjrRBvPJs/XM6T0c3tBoP1DAQS6xaj3kStYDIWtvQSIM3imlzKIf
	B4OKklUAI5KWD5jgH9mMjJiv81cnfiv2GUNgXeAk2h6yR7LK2TXlBOE1+AeyNTMeGdlfyHUCF+PMy
	Cz5jjDcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8ke-00000008A40-2RSp;
	Mon, 14 Dec 2026 16:18:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8kb-00000008A1b-46Vq
	for linux-amlogic@lists.infradead.org;
	Mon, 14 Dec 2026 16:18:11 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB9oX396756
	for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 16:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=; b=SkB7Q3B7Lz+ITJx6
	p+V39MMjvE9Hm+OgCS+9BWZb6oPJPbBF0G16coGwpk2XrGNSWll1LviY9ScspbAN
	rFaUvh9DTmYe84XsMFKf44wj85sMuqf2gprVST6RoCcC2A/uBCAwDgRw6mHY5Gp9
	MpJ1Ln92BWdhlNpzShWf01sAHiqIMikqE3N7dK2bS2CvmkEfm8oOno97fPNwHIFi
	GV5S26skAmuQ99hC2LQeZvfSr2ZC6yFVS6uWra/JAjL0xkjGUnfL2Gx6X0hwHU8K
	Y3ZtkjEXSa2nxtIpd0lRJ6qbf2f9zyZ225R5333N+TQMq+me3cJM+Xf8bLtZIOCR
	Z+tbNA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegchdfg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 16:18:09 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1aa0dbb8cso1138422a12.3
        for <linux-amlogic@lists.infradead.org>; Mon, 14 Dec 2026 08:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265089; cv=none;
        d=google.com; s=arc-20260327;
        b=IMIXpjlSIbKtWwgnLYzGxzorvyRfrpTal1L3Yy6GVysrlUJoDP7Q7o37ez9Rvkpv00
         ZH0hK+ApsSKfbJmKX3GMwoYw5PO005KSVR02hoYsFAz69seTIqquadfoKH+x9S36VOFq
         Ez/Y9Iw//xMToLZbNqzEQsWEL0VDsuimVKIVW8hYDSqHdFcWTyZxBf5o1bLJ4Gyv2R5Q
         FHV1CY/ov1U87zTk6LFB4cMM+qRmYUQZeSASMq/dGUS+vgKmUC3ZbVv+o+RcBr0hfQrV
         Jzxjs7Gxbxa/RtRa03oNANQ03rEEmMK8iy4/daIRMrWG/PzRt3JtTimum5ZrqjV1Y0OL
         EHfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        fh=BHH46KcEKJs4sqJsIYBwkY9SI4/llp7CBgpK6rHinFA=;
        b=SX3PWOOFbOIb7RRMyykm5urzVRRST1g9SSPmj9OJI0nz4JcoHkcQx8u8vGmcYbLf1e
         PxEDJS13rX/S48I1XYSA5OxP+P/BzwpmOWwiTsaItQ6pOUy6hdi2ClNEuJxGT+jKHVOq
         TLz7K3ms6hrW5usx5aFl4xydKnk9/KGk9zcie6RfYIfysCHXYLpSk1jw++XMsdZIRCdM
         P+zhqPWN0ebACCsr6VFTFT0XT1QiT8WrVT+vCGvVn3LmZIIUs0il0jRZ6vz99kIYvGYz
         Xk9WV3LtOkM1VfB9fJYRkV8eK/yOqaTWq62dde1fdQDvin1p15keZ605lPES+tJlN+09
         7Xog==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265089; x=1797869889; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=RU4ZAzJK+n4pklQNHCxxSw5QmdSIpZGgFA4oYcsWRojn/lL2cNXRe11umWJQU8BoTI
         45Aw8sQfRWPtg+YT8nVft598Ru0FZQO951UmT8mkObQYyExWC/ga0FcasiOWI9RhIv7N
         m+VpM1KPNJK6aehPsLfI1rdrqHyvIOm+DYpCNpa0ZIydecKJdezp7BpC64Fo7S2Pj0hV
         034/iFVkcxx5/XRP3+lAtwLZNcUFsHBJ+74X6APsTSLW8pH5SH4JYsNhgIVLn50EuSYw
         kpSGH5jNY8/NvcoSapWC7xRotd8DraFWv0oGqgZeiOiSLAfHLPDze0C5+/xoJoxvB7w7
         j5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265089; x=1797869889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=1v/7Nu+wIPOE6YhCFFwVrK/pVTkULt2KzUikebWbtK6km442d2S/kRJzmAVAofCHtH
         8kgrZ5lhcB1hUzWLq7vmfqXm0h0YUmkorYNzTuj7WieWb+3wwZc0oKYjytmI9HFnO2Br
         tLRlq/je0uG37P90nF+6TDHDbavHiCbbZzgVt0l6MJAHvCfA4TQeQcMmc5nH4R5e2ce/
         lgSz/BK3dQtP7ZRg9ReS5XnmCR583WsWxIm4RTC0kUKP2usumq0BKLh4O3MD0j1qe0RK
         +we7wKXoLQ/r9imkALefw06lp9/vqLJ3Ovc0tYTokin1lyr45DE27CmQWHrsCP05Jf+d
         ZZlw==
X-Forwarded-Encrypted: i=1; AL+hErG5EhNBcPiVhusrEDdZxjLxycb6+i7xGz7xAguSqdNUgoFI9mVpTx5YjlWz851175l/DAe8qphImiQR+9Wr@lists.infradead.org
X-Gm-Message-State: APuU4Z/3dE54f2AD+UW+mDpEw3BbQ3deORaUFCsSvJc0QV8vigiY/Dlk
	/CBLMpzReCNo9RYLZKtdXaCNpj5btgsO6e0JJmYavsYVDm36l7/27A2oQu7ti1CfYlZ4Sx6y8PW
	4w9neRKAVDOq+70ITKJH9ETXtVj1trRGV80Er9M8acQP6JFLGthg/SoXYSXSqky86gH+0vLSHaK
	FQKTYJWc9ie4hJVo8J7SY3ZZusXpYV4AEr7dT12BxwuSHuDGcH
X-Gm-Gg: AZFdTZdDULFhxkd5oP8R3F57Z52muOlRHvg0yg1ihcHlc/2xd7PMqzlO7JZ2gQt7Vb2
	mRkya3TzNfO1J8JWjlaWtYmKqKOu8lYBA4daoXBHK7dPw0H0kcaxHsv8NPjaYGdEDDB1OhLLlLK
	+VvW8ReEpysxJSE7Jg1ycXU3hgB9+UP6hQK6fyx3rBA5LNsel/EFYZbKcgAPqJ9GI5hOhL
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-422f4d78a74mr6333094637.81.1797265088647;
        Mon, 14 Dec 2026 08:18:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id
 adf61e73a8af0-422f4d78a74mr6333038637.81.1797265088010; Mon, 14 Dec 2026
 08:18:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:55 +0100
X-Gm-Features: Aa3M54pJr9606ZeUNjO2R9xQQrf0NyXOYQMxygUT7coB2BoFwHpaGq0oQ46UbMM
Message-ID: <CAPx+jO9aD5R6v=w1G1w0R5rXTiRUgkmB0b+SfQZap=BA3=GOQQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Proofpoint-GUID: SLa-4KfRL8h0Ir0O2yD_dhH7Oy1d223w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfXwO/1ilErZZ7W
 NP1Wxrga+pzlBrimZ1URP41z6/36hPJevxQLiEx3/NBpXgwwZcfwWw4auh471X93Ix4iKtXb+ER
 AbXoEAIrfrdUO5PnR5D0FNjIb+yEhomroQ++rmufWlAS1qkDwOjKTjJl2vG3IiG40Xj/ZjMTrTG
 Pjke3cVe6/UlQphy2XEUh5gTtDkLImWm6U5oJqQi68M06enZe19sACI6k8s9YqhmPU9kxuZtt9n
 2sYXRQbxAXlh2yZexMF9/QUFtQ+TSkNQeZuL4gtUEPFsmc0XKy67COLXd8SG67v8G7N26jRdTdY
 BlebFKprY7KyMAmycUcscSttFJIf12dTxlcKkbkVt86f3L/bSTJBaALmJW9+O9n6N7ttw6Bvimo
 8ZWmiSPwPeYFAszRoG9vlx5Jy59aMfiQPfBSmeDKL+9oUsD4D/WvwyVGeeVqzX4CyKsz+yosu9k
 UARLpzNytpn9/y44+TA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b2016c1 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=Byx-y9mGAAAA:8 a=TQXEUrhiGABe7icBU40A:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: SLa-4KfRL8h0Ir0O2yD_dhH7Oy1d223w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX9k5GhOs7CBT7
 nV/IV0lVwdguTykw4WA/NKyALEVvvyb+ZtA8XfQnJ+BnUVvJ+vbSPZMBkTU2Dj98a/hJHw2BJKd
 uCv+/o88Hk/9d5v317AKeLRzywFJ43s=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140064
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_081810_018114_0AC75128 
X-CRM114-Status: GOOD (  18.70  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMjowOOKAr1BNIFBlbmdwZW5nIEhvdSA8aHBwaXNjYXNA
MTYzLmNvbT4gd3JvdGU6Cj4KPiBtZXNvbi1teC1zZGhjLW1tYy5jIGluaXRpYWxpemVzIGFuIE1N
SU8gcmVnbWFwIHVzaW5nCj4gZGV2bV9yZWdtYXBfaW5pdF9tbWlvKCksIGJ1dCBNTUNfTUVTT05f
TVhfU0RIQyBkb2VzIG5vdCBzZWxlY3QKPiBSRUdNQVBfTU1JTy4gVGhlIGRyaXZlciBjYW4gdGhl
cmVmb3JlIGJlIGVuYWJsZWQgd2l0aG91dCB0aGUKPiByZXF1aXJlZCByZWdpc3Rlci10cmFuc3Bv
cnQgaW1wbGVtZW50YXRpb24gYW5kIGZhaWwgdG8gYnVpbGQuCj4KPiBTZWxlY3QgUkVHTUFQX01N
SU8gc28gdGhlIGJhY2tlbmQgaXMgZW5hYmxlZCBhdCB0aGUgbGlua2FnZSBsZXZlbAo+IHJlcXVp
cmVkIGJ5IHRoaXMgY29uc3VtZXIsIHJhdGhlciB0aGFuIHJlbHlpbmcgb24gYW5vdGhlciBkcml2
ZXIgdG8KPiBwdWxsIGl0IGluLgo+Cj4gVGhlIGlzc3VlIHdhcyBmb3VuZCBieSBvdXIgc3RhdGlj
LWFuYWx5c2lzIHRvb2wgYW5kIG1hbnVhbGx5IHJldmlld2VkLgo+Cj4gRml4ZXM6IGU0YmYxYjA5
NzBlZiAoIm1tYzogaG9zdDogbWVzb24tbXgtc2RoYzogbmV3IGRyaXZlciBmb3IgdGhlIEFtbG9n
aWMgTWVzb24gU0RIQyBob3N0IikKPiBTaWduZWQtb2ZmLWJ5OiBQZW5ncGVuZyBIb3UgPGhwcGlz
Y2FzQDE2My5jb20+CgpBcHBsaWVkIGZvciBuZXh0LCB0aGFua3MhCgpLaW5kIHJlZ2FyZHMKVWZm
ZQoKCj4gLS0tCj4gQUkgYXNzaXN0YW5jZTogZ3B0IDUgKHBhdGNoIHByZXBhcmF0aW9uIGFuZCBy
ZXZpZXcpLgo+Cj4gIGRyaXZlcnMvbW1jL2hvc3QvS2NvbmZpZyB8IDEgKwo+ICAxIGZpbGUgY2hh
bmdlZCwgMSBpbnNlcnRpb24oKykKPgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL21tYy9ob3N0L0tj
b25maWcgYi9kcml2ZXJzL21tYy9ob3N0L0tjb25maWcKPiBpbmRleCA3OWJmYzQyLi42M2UzOGJj
IDEwMDY0NAo+IC0tLSBhL2RyaXZlcnMvbW1jL2hvc3QvS2NvbmZpZwo+ICsrKyBiL2RyaXZlcnMv
bW1jL2hvc3QvS2NvbmZpZwo+IEBAIC01MDQsNiArNTA0LDcgQEAgY29uZmlnIE1NQ19NRVNPTl9N
WF9TREhDCj4gICAgICAgICBkZXBlbmRzIG9uIChBUk0gJiYgQVJDSF9NRVNPTikgfHwgQ09NUElM
RV9URVNUCj4gICAgICAgICBkZXBlbmRzIG9uIENPTU1PTl9DTEsKPiAgICAgICAgIGRlcGVuZHMg
b24gT0YKPiArICAgICAgIHNlbGVjdCBSRUdNQVBfTU1JTwo+ICAgICAgICAgaGVscAo+ICAgICAg
ICAgICBUaGlzIHNlbGVjdHMgc3VwcG9ydCBmb3IgdGhlIFNESEMgSG9zdCBDb250cm9sbGVyIG9u
Cj4gICAgICAgICAgIEFtbG9naWMgTWVzb242LCBNZXNvbjgsIE1lc29uOGIgYW5kIE1lc29uOG0y
IFNvQ3MuCj4KPiBiYXNlLWNvbW1pdDogZmU2ZmY4ZDVkNjc1YzAxNzkzYjlmMDUxZDE2MDU1ZGQ0
YWE3NTI0NAo+CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVh
ZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1h
bWxvZ2ljCg==
