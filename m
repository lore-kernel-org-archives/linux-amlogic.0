Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A26D9606A320
	for <linux-amlogic@archiver.kernel.org>; Mon, 30 Nov 2026 15:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J9AG7uGo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kE/1Uptc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XrkvPBJgMqbK3wOBL52tm8xlxTvQv1wHw79KRezM/1A=; b=J9AG7uGoZrD8F+qwDDs9CvPReV
	cyuSGGVOStEQLvjNrYZvNFpiteyR3xSmdubIEyR9k47MXHq1VP3hVJs1GVmnbkuDkt20QGPFxAram
	32QcNl5LL1V0OF+Qx/7FgfPRcTXJUsBYLXm03naWzM5TzbkCm7IFTk4egTOaHnqz7uWmN4tJOvLY1
	kep1gu8m8kILkBa57Gboo4VNk+Rggsr2QsJUmTzSo/KD7UE+z2N0Z3dOgUJo+HvD0AQCG5KgAlkvq
	DkFe+8aNp7LH+FdwPHLtssUtRQzukaBhkd7Qa3QJzvS0sed62JfSuTkSBS2eDG9VuomtUuRdxMzMj
	866EfS/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3hf-000000055f2-2Qf7;
	Mon, 30 Nov 2026 15:54:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY3hU-000000055Zr-3YQS
	for linux-amlogic@lists.infradead.org;
	Mon, 30 Nov 2026 15:54:00 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkZOK568183
	for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 15:53:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=; b=LSxI4NKCcvDyD+pz
	4yLtpg3zQgN0ABxrr8pDXuIGQXCELV4xCJTQxGWBDE9rsfG2cSYhNb1dveBwR8Ut
	40+UxLOgLXJ8bQjK0Bk7a4/PtJr3EIhphbInZ+411ysgevXY0dOSeGyORvwspwlx
	47iwJL9eb7dRpD0p/xz7vwoVn3ze8S1BeJ1HHOMxJIKLcJfW3+L0wtQsDkOwFGKY
	LNeaIfmORS1OpLkyL98V0IIjMNgL4M88B4uyOOqFzcsT7bS5W98z1yhqAS/maDm0
	l129C2gDHcvPka5+Ycd1d6NnqbJ0whThW327UEj8SRfOmArnNALK/Y/2ktb2Igq1
	EPGSDw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skykkyt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 15:53:54 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so3264917a91.0
        for <linux-amlogic@lists.infradead.org>; Mon, 30 Nov 2026 07:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054034; cv=none;
        d=google.com; s=arc-20260327;
        b=FmzSkY/LPxxVOfNyv+4g4tGZONWQkI+LN5CBm1MGKV97kU86BHkEIQFfYr9rOR6TXZ
         8OGR42XiLp1O5Cum4ZEEtcw632fYeUrbBY0MCT9F2sjIP+4HtwTu3/Xmx7JWxDz7Efx/
         4RACRiDerY/Lq25Pom3Vaq2gO1WGR2RdZnzfyBvb314+MuF+Rmql5CuosiurRyQi98I3
         o0m/ohkUU5dVzd+f2MZ0eo6NwXfCegXeQyhfc+wjEj9byffCSuHwTOgkGyaZhZGqrQLY
         LCPyiLSsnhTzITFARyiLtLE2qIMvxvCJXMPvlgtM8U2AS+/mJ2pTGdexV9pIQsHM/i0P
         CKgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        fh=tFDxXvNcSkcHTfecChr0J6R9FjVJSP/9u4cevKpjJmU=;
        b=i1I/HNOTTgU6thuC/2jVV+3EjnsBVvkYVVo2n6qFi6xh7rkLnF8XUaecySXOkczSEs
         bykJd+WZJpvSqgSNa5zzk5rnDruaGr74JLD6gi6RMQ3Tp2MbuwZfPWQeDhlEc0yis4qb
         t8mAyBkA9xV2v2zp4YTLQGAgFpK2tvCNcp1ULkgtQ422utQuqPK+wtpP+EQOuhDZUHjD
         U1v1aoln1gPp3M+Ps4GqrgJ2nWQiN0n0YoAJec07D1saNMoNVwYS4Q2b5UqyLxz3sg/a
         Qpfk6klq1SL/nGD/hDGmPZOXDd09kRycT5umbRYyVQ34KVCFvKRyirpLZ1EP/3cBygN7
         85yA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796054034; x=1796658834; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=kE/1Uptcb0j6GBx/04R3kv4tSY7H1QWIFoFFCLOYOe180xp4ZW+vOlpkRs7ySeNmT+
         MGnJyLgu8+4oKfYxqtnCbXTMSvbw4Z/0Rzn1j6/zlXJhlZYtLfkVqI4kUcKPkVHpCiUv
         dIQMI4ghKWg7oXCa5r5HdbrVIcR6qKw8JMBwqjZjdMH2zCJ5Nt+80683k2LNiN+gZhI3
         IOA+owyLgc1CqL6P8qd5pPmKPK5GN6urpS6ijBsvr1xsN0ION+gnZmHUnF2KxKXNMQ+a
         uCPnN1nQ77UqVyDTnL9qncskVljsXGtwfT5HIV7XBQQUvGvXeB77IJpp73usdWJkykt8
         +DGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054034; x=1796658834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=YqNr/T2L6xJ01CwE8kWuYK2zogZSRLHnGme3tyLPVGvnZ2BeS7Ctm4RCFPp2AVrxLr
         gsJgVg/GbSdIBMDwxB+JBxcNJO4WB834C1sT418Gfh2SKiO/SI7x8cnhVHVfXETqy9CA
         UvWKzozb5RVAt//Lg/i8foN+lUNow0KYRmbL6lA4WEWIS7JAT90Im1EJC+gwDOt1UEpj
         y3x84i+c7gq1XvAH/0W2QCTO84OguFh1sVOUuVRkKxJGSAzOyD3JBtbBL6VshFeFY0Ku
         i+7VPlHtZ9kiPvFAHgREn18/eQFLrvOXX93HkUf0IkILzrnmiJfmc+maQjOh4e71gIWo
         CLbg==
X-Forwarded-Encrypted: i=1; AL+hErFTuST+8px7Or3hbQOPopzbI9mQMZpopuqR18JAQx4t2KZI1onHVgHHQCNOZGww/kaw4MnE2oN/vagVVbqJ@lists.infradead.org
X-Gm-Message-State: APuU4Z9GvQDX678SoupfQJIARqPevoXwzz4SuGb1YS6HSty0Qs3W7/sX
	JdTzmPBg4pBTPz7WaN4ZeyO8Pc5lO6JA8wFkoicvwmlL3qyUFAH7/WeMY90MiiDDIBNq12CNgr7
	S8ZjKhZEjEh1RTA5PzK1veSIXwpH7UgUtBreL2asbHwFx04EuQKDOT3ncZKE2qz8MLW0sJh5+Ag
	ymzsMor6xkjDZBxYQty0k356zm2pbpduX90zx1eEisFpxgy4Ah
X-Gm-Gg: AZFdTZeJuBwXd7zFIPh3oLt1Xa+yPkXQL6kxEMRiKUIIY75c2eGPO3KM2/RsEQseRay
	sfm5aJe1lw3slsiIP0GjNFlPrMXjpfG5RSv5lbXLt7KbpmmSIkOqOVIUE40fe5TOfRnZLJF+uhx
	fLKc1bTzlyaasivH7KwdVdbpMmUT3p4uwGbovBHrwUEjX0QAJ5AVh9G5WSlw==
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id 98e67ed59e1d1-3b41c9ba746mr31253773a91.63.1796054033579;
        Mon, 30 Nov 2026 07:53:53 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id
 98e67ed59e1d1-3b41c9ba746mr31253747a91.63.1796054033046; Mon, 30 Nov 2026
 07:53:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
In-Reply-To: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:53:41 +0100
X-Gm-Features: Aa3M54rgeCt7YoSMi-ablruM5UbNCOIcTsW8wu6D8djDBFN7wQr6DPv-GAgYPbc
Message-ID: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask (RMEM)
To: rong.chen@amlogic.com
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX8U/AKEIDXpHI
 n5t/20cWzA5cqu1OGiW37553Qk7w2ljdNvTLU2kX3qzpln/+6AbXDSS2xju92ZWHywSV8xpZC6N
 v3MlEBpZAGpvgKREkqfxwxei1MB4gYgSiaP980a/OBKcF4T/O5cqLjKplV287MVRn6aEKaPak9S
 ato6Nk1ZvCqz3Q8VQv/cHZ2WxczcQTOfLXbdx8DJzXMKxmHoiwQilQBpsFwr8G3P4JiXcxiRCpH
 7TM8udFvPi3xAlAXtrrSARoVR+VtAh7YRLxnzD5HiF36Pdd1C1YSUweX4Dq4ueYhzPkY/JX09GH
 yy1QogiFh+WcQqlarq35lgv9FqEv/89bLaj/b2uwwMXMgapB8y3Z+aqm1FjOVLYQm1mPoPhFEKs
 0nHKnI/GUL+ILY/75qKoHYO8AV9HF5eGE+Dhplu8eGS084rQlALRfqeaxUpx4fXcl4pyhGX9Eqo
 Y1x4J2hTTArNqPzFaRw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX/GHHNN7vh1gn
 +TzXMIzKi0wswAGUvn194+IBzYA6OGeh+1WesONUGivJyPzWicOo/KTPiJqwK8UvswwdV/Yitd5
 mfRHbwaDocJrf9QnDhdPUPBn9iNzRvU=
X-Proofpoint-ORIG-GUID: 77TtZ6Gpuo-Br23J8vg_6b6-qakCbp6N
X-Proofpoint-GUID: 77TtZ6Gpuo-Br23J8vg_6b6-qakCbp6N
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d9c12 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8
 a=RSESMYnETn-0nVrS6OgA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_075357_003435_18C82100 
X-CRM114-Status: GOOD (  23.41  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBOb3YgMjAsIDIwMjYgYXQgNjo1M+KAr0FNIFJvbmcgQ2hlbiB2aWEgQjQgUmVsYXkK
PGRldm51bGwrcm9uZy5jaGVuLmFtbG9naWMuY29tQGtlcm5lbC5vcmc+IHdyb3RlOgo+Cj4gRnJv
bTogUm9uZyBDaGVuIDxyb25nLmNoZW5AYW1sb2dpYy5jb20+Cj4KPiBGb3IgVDcgYW5kIG9sZGVy
IFNvQyBmYW1pbGllcywgdGhlIFJNRU0gaGFzIG5vIGVmZmVjdC4gU3RhcnRpbmcgZnJvbQo+IHRo
ZSBTb0MgZmFtaWx5IEE0LCBSTUVNIGFjdHMgYXMgYW4gaW50ZXJydXB0IG1hc2sgZm9yIHRoZSBk
ZXZpY2Ugc3RhdHVzCj4gZmllbGQgcmVjZWl2ZWQgaW4gUjEvUjFiIHJlc3BvbnNlcy4KPgo+IEJ5
IHNldHRpbmcgUk1FTSB0byB6ZXJvLCB0aGUgZGV2aWNlIHN0YXR1cyBpcyBpZ25vcmVkLCB0aGVy
ZWJ5Cj4gcHJldmVudGluZyBjb250cm9sbGVyIGhhbmdzIGNhdXNlZCBieSBzcHVyaW91cyBJUlFz
IHVuZGVyIHNwZWNpZmljCj4gZGV2aWNlIHN0YXRlcy4KCklzIHRoaXMgYSBmaXggb3IganVzdCBz
b21ldGhpbmcgdGhhdCBzZWVtcyBsaWtlIHRoZSByaWdodCB0aGluZyB0byBkbz8KCklmIGEgZml4
LCBzaG91bGQgaXQgYmUgdGFnZ2VkIGZvciBzdGFibGUga2VybmVscz8KCktpbmQgcmVnYXJkcwpV
ZmZlCgo+Cj4gU2lnbmVkLW9mZi1ieTogUm9uZyBDaGVuIDxyb25nLmNoZW5AYW1sb2dpYy5jb20+
Cj4gLS0tCj4gIGRyaXZlcnMvbW1jL2hvc3QvbWVzb24tZ3gtbW1jLmMgfCA0ICsrKysKPiAgMSBm
aWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvbW1j
L2hvc3QvbWVzb24tZ3gtbW1jLmMgYi9kcml2ZXJzL21tYy9ob3N0L21lc29uLWd4LW1tYy5jCj4g
aW5kZXggNDlkZjMzYmJkOGU1Li45ZDliMDBiMTk5YjYgMTAwNjQ0Cj4gLS0tIGEvZHJpdmVycy9t
bWMvaG9zdC9tZXNvbi1neC1tbWMuYwo+ICsrKyBiL2RyaXZlcnMvbW1jL2hvc3QvbWVzb24tZ3gt
bW1jLmMKPiBAQCAtMTEzLDYgKzExMyw3IEBACj4gICNkZWZpbmUgU0RfRU1NQ19DTURfUlNQMSAw
eDYwCj4gICNkZWZpbmUgU0RfRU1NQ19DTURfUlNQMiAweDY0Cj4gICNkZWZpbmUgU0RfRU1NQ19D
TURfUlNQMyAweDY4Cj4gKyNkZWZpbmUgU0RfRU1NQ19DTURfUk1FTSAweDE1MAo+Cj4gICNkZWZp
bmUgU0RfRU1NQ19SWEQgMHg5NAo+ICAjZGVmaW5lIFNEX0VNTUNfVFhEIDB4OTQKPiBAQCAtMTA4
Niw2ICsxMDg3LDkgQEAgc3RhdGljIHZvaWQgbWVzb25fbW1jX2NmZ19pbml0KHN0cnVjdCBtZXNv
bl9ob3N0ICpob3N0KQo+ICAgICAgICAgY2ZnIHw9IENGR19FUlJfQUJPUlQ7Cj4KPiAgICAgICAg
IHdyaXRlbChjZmcsIGhvc3QtPnJlZ3MgKyBTRF9FTU1DX0NGRyk7Cj4gKwo+ICsgICAgICAgLyog
aWdub3JlIHN0YXR1cyBpbiByZXNwb25zZSAqLwo+ICsgICAgICAgd3JpdGVsKDB4MCwgaG9zdC0+
cmVncyArIFNEX0VNTUNfQ01EX1JNRU0pOwo+ICB9Cj4KPiAgc3RhdGljIGludCBtZXNvbl9tbWNf
Y2FyZF9idXN5KHN0cnVjdCBtbWNfaG9zdCAqbW1jKQo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IGQy
NjE2NzI0ZTAxMTMyMzc2Yzc4ODcyYjgzMjRmMzg2NTlhZjlmMjgKPiBjaGFuZ2UtaWQ6IDIwMjYx
MTIwLWE0X21tYy1kZDRiOWIzNmNiMDAKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IFJvbmcgQ2hl
biA8cm9uZy5jaGVuQGFtbG9naWMuY29tPgo+Cj4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCmxpbnV4LWFtbG9naWMgbWFpbGluZyBsaXN0CmxpbnV4LWFt
bG9naWNAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LWFtbG9naWMK
