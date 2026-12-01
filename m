Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B2E606A32F
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 02:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTOAxAa5;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=nbDfJMMC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Cw02NMMVYda1ysB9VklFFoxrzLfXQVllVm5rR2WIACA=; b=aTOAxAa503LY03WViZAB4UQycX
	SvEXUJ9aiFCDkXA4Vr6aL2HzCmDtFkCVPjAkdVqz13cfZP5TtVqX7PJPpZ/pFJHX0crptHrrhSvIL
	MX45k9eLyOSwHtWT4QkCNiGTPzFa5C8mcGr9uQoOnMAXvSElYiqY4D8ucMNpqui1H0Is8T89rB8pX
	HvGTVU/WKkcDdO7AbUQawP9epf2yymYOqWsZv+FbNfkW7Fus7r+9HLi1mU42IIBCOtGCyTjPeI217
	XqsDnLU8KGcswqUL+nNruZYvYyE+VdOGBL+Jc6GeadKajhch0Gtek9JtHSwC1EF0f5q1yGEw8Hh/f
	dcGEE3Mw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDaH-00000006Jp3-1KIw;
	Tue, 01 Dec 2026 02:27:09 +0000
Received: from mail-japanwestazon11022098.outbound.protection.outlook.com ([40.107.75.98] helo=OS8PR02CU002.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYDa3-00000006Jjc-0WIT;
	Tue, 01 Dec 2026 02:27:07 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uxKp02ImGNYm1ven5JuBnA87bajKr36Ttr277291UH1i8RqBIHHqtAKNEJnSpd35A36Ep7ow7w0i2MdjvZJWI7Xy70R/SzaPP4Ovdy6gXHQeuqx1AilCMS7wNQ39o/MLs6R6tb2uuDl+5xqh9eCOsI9mFMPwpZRMGs2Z+hwAcUQ1HP4FM+DdoXYjC43s8hJILGr+u1QINs++aZGxZKMhTLnR3TrmE6IdxJUHlGRBMOCMJ9dj85WdVd8G8CA4SiEu+7Uos1BNQp6umUcMVFr7lVB5oDkfGYmRYjJkQN31botrPlu2WMbtV95dSEBCAfRA5pcFwUtq6HJS1BBux/mm9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=baiO+oy6mMDMMzWwT4ZuwpxsXxbZL+zkeMVcP61ut3I=;
 b=E3sXyFMwIq5kzguEP/xQIlRkDqT6Rp8i6sJUnjBm4CDQV6CYEis4QEdBxw/d2Yj+F/7HePbHxsK5t20TteQ4z8dGKcuFf5XQytAdDmYkljlTp1zh8RVMopPbjtOvE5bRPsbpeWc8N1kmgGzELr/GfpZsRt1C+vU+/CHRIHSQkjG/HAwJwOkqOlzq9KcPWkzhThqV3YuZaTi6THQjcLnvsTCnt+Feu7q3rK5/ryDwIHzWql0Q+7lDWbT9phB+55Gu+EQEWeMWL7nJvKxA0+zcI9XGafLnonqURiAcjnTGPAk6JvTDD6xqv99GEYzwUqQboTCd4apOQ6sIgL4sCknt+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=baiO+oy6mMDMMzWwT4ZuwpxsXxbZL+zkeMVcP61ut3I=;
 b=nbDfJMMCEbgwoDCfoEtH2kAQxQXlyt5/Ux3T+fR0D18cbzqY7gkjbJKYzqaGd0QyZXSyI5yPt2TO4WFLmY2xhgUpZVmew/qIFTrLJQwlNX//aj52ZqvL4WHeiBZagLBLEa9d5kOdMB0z2GtRIarHI3wl4DTDm5CmZXefd9NONxVQfv3TnUsiaFS/THntsCZ94S4SmfJnGjBPMR4B6VsVtycN7cVCXrE+fB5dtFCJRYnnnu3m4geIk5+qSgR//s8ZpWdpG5OaJesogJL29RXqOrF42oLYBgyfuKMDaNIRINDSBzGSQFAvT6GPNyxViHoMgJpk/x4SVcECewoqinAt+g==
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com (2603:1096:820:ca::7)
 by TYUPR03MB7137.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 02:26:47 +0000
Received: from KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506]) by KL1PR03MB7149.apcprd03.prod.outlook.com
 ([fe80::2f06:12a:fff0:6506%3]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:26:47 +0000
Message-ID: <e3f849ee-2210-4524-8d30-bde104256dee@amlogic.com>
Date: Tue, 1 Dec 2026 10:26:43 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC RFT v2 2/3] clk: divider: add CLK_DIVIDER_INVALID_ZERO
 flag
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Kevin Hilman <khilman@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, linux-amlogic@lists.infradead.org,
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261029-meson_refactor_n-v2-0-ff4ac74e527b@amlogic.com>
 <20261029-meson_refactor_n-v2-2-ff4ac74e527b@amlogic.com>
 <179390104085.2573818.16461908615505096359.b4-review@b4>
 <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
From: Jian Hu <jian.hu@amlogic.com>
In-Reply-To: <1jjylusicq.fsf@starbuckisacylon.baylibre.com>
X-ClientProxiedBy: SEWP216CA0055.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2bd::6) To KL1PR03MB7149.apcprd03.prod.outlook.com
 (2603:1096:820:ca::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: KL1PR03MB7149:EE_|TYUPR03MB7137:EE_
X-MS-PublicTrafficType: Email
client-request-id: b98cf387-a5c1-44d8-99b0-6b08b5f4583a
request-id: 289506c7-1bc7-4290-ac28-08df4f528c56
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|366016|7416014|376014|10067099003|56012099006|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: gVtUiRsKLrmaojhusVEm6qs5nZu3Hvku1ksuDrp8B/VPgqelmfvYbdmZr9ZP5W6k5ADTxgefoeiGyc664RoMSDfmH4p1EvN5BHS6AkyRfqb0k9aTZwDEHqfPrfCVWNbK8q06+KZWpa4dDwg0crbhySe6gNjpvBZ1soFQ5zztQwUqZmpV5+pTie4qtTm5dr0V9IVRcM2rRGKgqlzwCsOsfcFHhNx85D2IQefczRIqa3JfCymlmU++37ThJBpKIwFEFDlEK2ycqT4VCzeXNzCFVfNyhGkxY028DgGAIeNtcai82Tq+Qd5bANOrBkI4ty1Xc0pmw3LxrZmkXEh8g/rewaBSWx4SuTgZyjyOsb3eQl0t3TxR0JMG5qD2OvHUQkJoNE5Avh0rW3BwK652haWAPKBfpiRQdtc9nl/cvfD/FIMnvehJC1bhHIBkWJuLfHeYxfb/RKpG8whH+hGKhLHZnc1+VmA50IJzXQ7eded9ZGKkif0TzGsWcOCC+fkfTnt5BA24Ifi0gCE+Db5GCLpFfiEGku426IloRWwCtmBnw3Ileep95PEbrgjUYl5Kuf0CPN2ySTu4Ksaqe7w2Yz4t5J1PZG7erpQBupEwlSLtJMNHxBDpPI432XAM+qCfMmurI5s79+j+Gq0foo1w1gGo+F9tfbuiDXEdHpAykc4ktY4=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(10067099003)(56012099006)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bVBmWHFmZHl3Y0ppRUpXYkxRUGlhUm9scjlhQ25iREcyd2NucnB0SVBWZmQx?=
 =?utf-8?B?YmxyanQ0OFZmTktQemxXaEtOZzVKT01ETnlhakFJZml6QWdpTXR5K3NmQmhB?=
 =?utf-8?B?RjVVNVZ3Z3h2MUxzM2JxSUV5UjNrNktBMjRkQ1Z3VkhoOWY0WkxoUWFxa0RY?=
 =?utf-8?B?OWZkV2ZPVWdKQVRCcUNrSWJ3WWFsS0FZSUY2OFNMaWVHVHVySzg1cGhxdklk?=
 =?utf-8?B?QlYrMVd4Nk1SVEYzdGNoU2VXMHFRUW1kMTVKeXE2L1JkcFhlSEovdFhzWWxj?=
 =?utf-8?B?aVpoQXZFNjVMd2pOcEsvQXZpdG5vOVdVN3pzMGgvTkl0TXJ2QmpLck1EUVFh?=
 =?utf-8?B?amJ4TU1TVlRSWkNOblVFMDAvRzcyWmJVNGVLeHRUNkl0TTdnQkNvLzlsWklm?=
 =?utf-8?B?SEJvSyt1NTZvSnRKMnhSaFpQNFBBdUt6ZGFUUUN5RFB0eC9SZ0Foa0kvRkRm?=
 =?utf-8?B?Sk5ramdDczNFNFRSZENOaC9pS05hWU8wUlhHak9oaDkwRldzQkRJKzFjR2th?=
 =?utf-8?B?TFAzRmxQQlBsS0xpTWFKb1ZmOW0vRFVBT21UeGFBb1IvTHc2VmVCdSs0cUJv?=
 =?utf-8?B?R0pobS9kVGd6aWEwcjRjcnpHWU9PQllxUW9lanZsdUdyQmRFNnFYK0drUGpY?=
 =?utf-8?B?cE11NjZJRDlUaGJCWDRBekJQU0E1V3dRcUZWd213ZXFTSFhWSHA0OUNiUERn?=
 =?utf-8?B?ckFRVUZGU1pGMGcvNzZDSDVYdzN1bDlETDZNTTNuUmh0QjlTUmFYRHpBL3VY?=
 =?utf-8?B?OE5RMStqN3FkTEp3eUhISU4wZTZ3WXdwM2VyeGR6NHk5dE1CU0g5Z2xOeDA0?=
 =?utf-8?B?Qk5NS3YwaHY0QjZnNG9hSkMyK1pjOG01T2FXNmFoRXRHWCtCOWFlYXF4VjBn?=
 =?utf-8?B?Yll0L1NrL1Y1S0lPZytkVVdnTzRzV0h3eTY3dGVSR1ZxK1J5UDdyM3I2dkRp?=
 =?utf-8?B?WU1PcHBhZXYybW1VRFN4UmpibnRxVVpQbzF6cTNuaVMrT083YTRRV1ZFYjEz?=
 =?utf-8?B?ZXl5OS96UWNhdG1JRyttYXlkOWMyZkI1aE5qK05aZVdoLyt3MmlHQmRVZndm?=
 =?utf-8?B?N1NWdDdNZnJubjVKRm16Q2w2VWF5cjM0T0d5SU9qbTI4WVlDOG9zd3EyL3Q4?=
 =?utf-8?B?TkZyU2xpdlpGZzE3eFhYbUhIWHpZbVpYWTE5aTc1K3VOTkRuZUdIbXFQQ3k4?=
 =?utf-8?B?NHkrZ1hxY2lPdlJFNXRKZWEyMURqUjJBNHJtNU9GTjFXZ1Q0OTlUNUw5ZWFu?=
 =?utf-8?B?YkN3ZE02ZzRYUngrZFd1QlFqaTU0eS9qSTllNzdkMVEvQXVrMDVEMTFTZVE1?=
 =?utf-8?B?amJpYmVRL0wxeWYySGVUbXQ0aC9vczVlODVDOTRxUEgwbXRORHhYdk9ibjh1?=
 =?utf-8?B?eGVVN1BxTnU4NmV3cE9tK09aS3hQWTUxeDZ1c3BPUEtKWTFla3ArS1BoUENB?=
 =?utf-8?B?RWJFSzZoOEdmZ01aanFoSUlRL2hFeGxjOWJOQUU0QlNtZklZQWdqVmY4Z1BZ?=
 =?utf-8?B?djN4RHhSVndyWS9CYTV5M3VWVEZ6elpUVFEza0NjL0VWb0FYWjRyajdtTS9D?=
 =?utf-8?B?NWU2Vm5LY1pqUktVYmUzSFljRk1Hb2k5eXNoZk9WUWRwVWx2MGRPYlYyT25n?=
 =?utf-8?B?NEZSNFBzdDlXem1hMGtWZVBSV0lBVU9IVVRSV09TdFpIc1NHTzlWZ0k1bnNv?=
 =?utf-8?B?QWJWS3luYU9CWHJ6VFlLL2x5QkNiWWZ2ZGtkaVJYR3FvSTdieVNQTGlCWmZ0?=
 =?utf-8?B?Q3A2S1pkZU9VcldnL0RIK1dmMFc3RnRhTEJ6L2MvSU85Q3pMRFNDY1BYMUtX?=
 =?utf-8?B?ZjM1NzY4UTRJNkpmcmhRaElubk9GZENZTUhlemdhMitmRGtYL1dVVlBpZ1ZD?=
 =?utf-8?B?TS9RZzA1bEhuL3k1bWhYRlN6NlVpUjMwQWc0cmZpYzBDai9PREE2NVovbk1w?=
 =?utf-8?B?K05OQWZwWENUWXhidUYzVDNTTmpXVEsyNEdiUXFpYTNZcU9vdFkxamw3OTNy?=
 =?utf-8?B?a1NWc3hCaHZYU0EyN0xaaXJTSnA5VnZUSkRidkR4b29razRSN1dqWUtmcStU?=
 =?utf-8?B?akFodUZMTE9Nci9YS0pCb1Y5ekhrOHZjKzdrMDVkUWVJdnZQdFZiMnFhbnhU?=
 =?utf-8?B?VzJoL2h6Y21XS0F6a3BWOEV5WGFFdTdlUlpOd1ZNQ2I1YUpHZkxQSXJMYjh1?=
 =?utf-8?B?L2p5SVZPVWdHWUJ3ZWtjdDZqNXNhUTYxSXdaN1dkNUZ1VFJiTXRKT2lvR3dk?=
 =?utf-8?B?Q2poTUZ6Rm1jVExMS2gwS05YcU81N0N3RDU0OWNsTjY3RWZNQjd3V1dBMTdo?=
 =?utf-8?B?aVQ5UlZwbjBreGVFQUoyekd4UFFUb2IrVlE4bDVFUGpkVUwxeStmdz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 289506c7-1bc7-4290-ac28-08df4f528c56
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7149.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:26:47.2394
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SWJi6S6DqwS97nztF6u1u70g74I6Add3XsIrqgaHEBPdtr0vran0P4uZQ0UZay9r7Xl33Ju5KWLLtQ78ivzNAQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TYUPR03MB7137
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_182655_207789_2DB50802 
X-CRM114-Status: GOOD (  21.82  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Ck9uIDExLzMwLzIwMjYgNjo1MSBQTSwgSmVyb21lIEJydW5ldCB3cm90ZToKPiBbIEVYVEVSTkFM
IEVNQUlMIF0KPgo+IE9uIGpldS4gMDUgbm92LiAyMDI2IGF0IDE4OjUwLCBKZXJvbWUgQnJ1bmV0
IDxqYnJ1bmV0QGJheWxpYnJlLmNvbT4gd3JvdGU6Cj4KPj4+IFdoZW4gYSBkaXZpZGVyIHJlZ2lz
dGVyIHJlYWRzIHplcm8sIGRpdmlkZXJfcmVjYWxjX3JhdGUoKSBjdXJyZW50bHkKPj4+IGVtaXRz
IGEgd2FybmluZyAodW5sZXNzIENMS19ESVZJREVSX0FMTE9XX1pFUk8gaXMgc2V0KSBhbmQgcmV0
dXJucwo+Pj4gdGhlIHBhcmVudCByYXRlLgo+Pj4KPj4+IFRoaXMgYmVoYXZpb3VyIGFzc3VtZXMg
YSB6ZXJvIGRpdmlzb3IgYWN0cyBhcyBhIHBhc3MtdGhyb3VnaCwgd2hpY2gKPj4+IGRvZXMgbm90
IGFwcGx5IHRvIGFsbCBoYXJkd2FyZS4gU29tZSBkaXZpZGVycywgZm9yIGV4YW1wbGUgUExMCj4+
PiBwcmUtZGl2aWRlcnMgb24gQW1sb2dpYyBTb0NzLCBjb21lIG91dCBvZiByZXNldCB3aXRoIGEg
emVybyB2YWx1ZQo+Pj4gdGhhdCBkb2VzIG5vdCBwcm9kdWNlIGEgdXNhYmxlIGNsb2NrLiBSZXR1
cm5pbmcgdGhlIHBhcmVudCByYXRlCj4+PiBoaWRlcyB0aGlzIGZhdWx0IGJlaGluZCBhbiBpbmNv
cnJlY3QsIHBsYXVzaWJsZSB2YWx1ZS4KPj4+Cj4+PiBDTEtfRElWSURFUl9BTExPV19aRVJPIG9u
bHkgc3VwcHJlc3NlcyB0aGUgd2FybmluZyB3aGlsZSBzdGlsbAo+Pj4gcmVwb3J0aW5nIHRoZSBw
YXJlbnQgcmF0ZSwgc28gaXQgY2Fubm90IHJlcHJlc2VudCB0aGlzIGhhcmR3YXJlCj4+PiBiZWhh
dmlvdXIuCj4+Pgo+Pj4gQWRkIENMS19ESVZJREVSX0lOVkFMSURfWkVSTyBmb3IgZGl2aWRlcnMg
d2hlcmUgYSB6ZXJvIGRpdmlzb3IgdmFsdWUKPj4+IGlzIGludmFsaWQuIFdoZW4gdGhpcyBmbGFn
IGlzIHNldCwgcmVjYWxjX3JhdGUoKSByZXR1cm5zIDAsIG1ha2luZwo+Pj4gdGhlIGZhdWx0eSBz
dGF0ZSB2aXNpYmxlIHRvIHRoZSBjbG9jayBmcmFtZXdvcmsgcmF0aGVyIHRoYW4gaGlkaW5nIGl0
Cj4+PiBhcyBhIHBhc3MtdGhyb3VnaC4KPj4+Cj4+PiBTaWduZWQtb2ZmLWJ5OiBKaWFuIEh1IDxq
aWFuLmh1QGFtbG9naWMuY29tPgo+Pj4gLS0tCj4+PiAgIGRyaXZlcnMvY2xrL2Nsay1kaXZpZGVy
LmMgICAgfCAzICsrKwo+Pj4gICBpbmNsdWRlL2xpbnV4L2Nsay1wcm92aWRlci5oIHwgNiArKysr
KysKPj4+ICAgMiBmaWxlcyBjaGFuZ2VkLCA5IGluc2VydGlvbnMoKykKPj4+Cj4+PiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYyBiL2RyaXZlcnMvY2xrL2Nsay1kaXZpZGVy
LmMKPj4+IGluZGV4IGY2ODIxNmM2NWQzZC4uNmMxNTIzZDIyNDc3IDEwMDY0NAo+Pj4gLS0tIGEv
ZHJpdmVycy9jbGsvY2xrLWRpdmlkZXIuYwo+Pj4gKysrIGIvZHJpdmVycy9jbGsvY2xrLWRpdmlk
ZXIuYwo+Pj4gQEAgLTE0Myw2ICsxNDMsOSBAQCB1bnNpZ25lZCBsb25nIGRpdmlkZXJfcmVjYWxj
X3JhdGUoc3RydWN0IGNsa19odyAqaHcsIHVuc2lnbmVkIGxvbmcgcGFyZW50X3JhdGUsCj4+Pgo+
Pj4gICAgICAgZGl2ID0gX2dldF9kaXYodGFibGUsIHZhbCwgZmxhZ3MsIHdpZHRoKTsKPj4+ICAg
ICAgIGlmICghZGl2KSB7Cj4+PiArICAgICAgICAgICAgaWYgKGZsYWdzICYgQ0xLX0RJVklERVJf
SU5WQUxJRF9aRVJPKQo+Pj4gKyAgICAgICAgICAgICAgICAgICAgcmV0dXJuIDA7Cj4+IFdoaWxl
IEkgdGhpbmsgQ0xLX0RJVklERVJfSU5WQUxJRF9aRVJPIHJlYWxseSBtYWtlcyBzZW5zZSBmb3Ig
YSB3cml0ZWFibGUgZGl2aWRlcgo+PiBvbmx5LCB0byBncmFjZWZ1bGx5IGhhbmRsZSBhIHJlc2V0
IHZhbHVlIGF0IHplcm8gdGhhdCB3ZSB3b3VsZCBsYXRlciBjb3JyZWN0LAo+PiB3ZSBzaG91bGQg
c3RpbGwgaGFuZGxlIGFsbCBwYXRocyBjb3JyZWN0bHkuIFRoaXMgaW5jbHVkZSBhIFJPIGRpdmlk
ZXIgYW5kIGl0cwo+PiBkZXRlcm1pbmUgcmF0ZSBwYXRoLiBJJ2xsIHRyeSB0byBzZW5kIHNvbWV0
aGluZyBmb3IgdGhpcyBzb29uLgo+IEhpIEppYW4sCj4KPiBBZnRlciBsb29raW5nIGF0IGl0LCBJ
IHRoaW5rIHlvdSBzaG91bGQga2VlcCBkaXZpZGVyX3JlY2FsY19yYXRlKCkgYXMKPiBzZW50IGhl
cmUuCj4KPiBGb3IgdGhlIFJPIGRpdmlkZXIsIHJldHVybiAtRUlOVkFMIGluIGRpdmlkZXJfcm9f
ZGV0ZXJtaW5lX3JhdGUoKSBhZnRlcgo+IF9nZXRfZGl2KCkgc2luY2UgaXQgaXMgbm93IGEgcG9z
c2libGUgZXhwZWN0ZWQgdmFsdWUuCj4KPiBUaGUgZG9jdW1lbnRhdGlvbiBjb3VsZCByZWFkIGxp
a2UgdGhpczoKPgo+IENMS19ESVZJREVSX0lOVkFMSURfWkVSTyAtIEEgZGVjb2RlZCBkaXZpc29y
IG9mIHplcm8gaW5kaWNhdGVzIG5vIHVzYWJsZQo+IG91dHB1dC4gcmVjYWxjX3JhdGUoKSByZXR1
cm5zIDAgaW5zdGVhZCBvZiB0aGUgcGFyZW50IHJhdGUuCgoKVGhhbmtzIGZvciBsb29raW5nIGlu
dG8gaXQuIEFncmVlZCBvbiB0aHJlZSBwb2ludHM6CgogwqAtIGRpdmlkZXJfcmVjYWxjX3JhdGUo
KSBpcyBrZXB0IGFzIHNlbnQ7CgoKIMKgLSBkaXZpZGVyX3JvX2RldGVybWluZV9yYXRlKCkgbm93
IHJldHVybnMgLUVJTlZBTCB3aGVuIHRoZSBkZWNvZGVkIGRpdmlzb3IKCiDCoCDCoCBpcyB6ZXJv
LCBpbnN0ZWFkIG9mIHRyeWluZyB0byByZXBvcnQgYSByYXRlOwoKCiDCoC0gdXBkYXRlIHRoZSBk
b2N1bWVudGF0aW9uLgoKPj4+ICsKPj4+ICAgICAgICAgICAgICAgV0FSTighKGZsYWdzICYgQ0xL
X0RJVklERVJfQUxMT1dfWkVSTyksCj4+PiAgICAgICAgICAgICAgICAgICAgICAgIiVzOiBaZXJv
IGRpdmlzb3IgYW5kIENMS19ESVZJREVSX0FMTE9XX1pFUk8gbm90IHNldFxuIiwKPj4+ICAgICAg
ICAgICAgICAgICAgICAgICBjbGtfaHdfZ2V0X25hbWUoaHcpKTsKPj4+IGRpZmYgLS1naXQgYS9p
bmNsdWRlL2xpbnV4L2Nsay1wcm92aWRlci5oIGIvaW5jbHVkZS9saW51eC9jbGstcHJvdmlkZXIu
aAo+Pj4gaW5kZXggZGM4ZTE2MWY5YzJjLi5mZTJkYmJiYTQ5ZTMgMTAwNjQ0Cj4+PiAtLS0gYS9p
bmNsdWRlL2xpbnV4L2Nsay1wcm92aWRlci5oCj4+PiArKysgYi9pbmNsdWRlL2xpbnV4L2Nsay1w
cm92aWRlci5oCj4+PiBAQCAtNzQ0LDYgKzc0NCwxMSBAQCBzdHJ1Y3QgY2xrX2Rpdl90YWJsZSB7
Cj4+PiAgICAqICBiaWcgZW5kaWFuLgo+Pj4gICAgKiBDTEtfRElWSURFUl9FVkVOX0lOVEVHRVJT
IC0gY2xvY2sgZGl2aXNvciBpcyAyLCA0LCA2LCA4LCAxMCwgZXRjLgo+Pj4gICAgKiAgRm9ybXVs
YSBpcyAyICogKHZhbHVlIHJlYWQgZnJvbSBoYXJkd2FyZSArIDEpLgo+Pj4gKyAqIENMS19ESVZJ
REVSX0lOVkFMSURfWkVSTyAtIGEgemVybyB2YWx1ZSByZWFkIGZyb20gdGhlIHJlZ2lzdGVyIGlz
IG5vdCBhCj4+PiArICogIGRpdmlkZSBieSBvbmUgLyBieXBhc3MgYnV0IGFuIGludmFsaWQgc2V0
dGluZyB3aGljaCBkb2VzIG5vdCBwcm9kdWNlCj4+PiArICogIGEgdXNhYmxlIGNsb2NrLiAgcmVj
YWxjX3JhdGUoKSByZXR1cm5zIDAgc28gdGhhdCB0aGUgYnJva2VuIHN0YXRlIGlzCj4+PiArICog
IHJlcG9ydGVkIHRvIHRoZSBmcmFtZXdvcmsgaW5zdGVhZCBvZiB0aGUgcGFyZW50IHJhdGUsIHdp
dGhvdXQKPj4+ICsgKiAgdHJpZ2dlcmluZyB0aGUgQ0xLX0RJVklERVJfQUxMT1dfWkVSTyB3YXJu
aW5nLgo+Pgo+PiAgIENMS19ESVZJREVSX0lOVkFMSURfWkVSTyAtIGEgemVybyBkaXZpc29yIGlz
IGFuIGludmFsaWQgc2V0dGluZyB3aXRoIG5vCj4+ICAgICAgICB1c2FibGUgb3V0cHV0LiByZWNh
bGNfcmF0ZSgpIHJldHVybnMgMCBpbnN0ZWFkIG9mIHRoZSBwYXJlbnQgcmF0ZS4KPj4gICAgICAg
IFRha2VzIHByZWNlZGVuY2Ugb3ZlciBDTEtfRElWSURFUl9BTExPV19aRVJPLgo+Pgo+PiAtLQo+
PiBKZXJvbWUKPj4KPiAtLQo+IEplcm9tZQoKLS0KCkppYW4KCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
